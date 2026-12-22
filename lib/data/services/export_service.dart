import 'dart:io';

import 'package:csv/csv.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../database/feedback_dao.dart';
import 'biometric_service.dart';

class ExportService {
  ExportService(this._dao, this._biometric);

  final FeedbackDao _dao;
  final BiometricService _biometric;

  Future<bool> export() async {
    if (!await _biometric.authenticateForExport()) return false;

    final entries = await _dao.getAll();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final documents = await getApplicationDocumentsDirectory();

    // One folder per export, holding the CSV and a copy of every attachment
    // beside it. The CSV names those files instead of the sandbox paths, so
    // the links still resolve once the folder leaves this device.
    final folder = Directory(p.join(documents.path, 'feedback_export_$stamp'));
    await folder.create(recursive: true);

    final copied = <String, String>{}; // stored file path -> copied file name
    final attachments = <XFile>[];

    final rows = <List<dynamic>>[
      [
        'Device Owner',
        'User Details',
        'Bug/Issue',
        'User Device',
        'Description',
        'Media Links',
      ],
    ];

    for (final entry in entries) {
      final links = <String>[];
      for (final link in entry.mediaLinks) {
        final name = await _copyMedia(link, folder, copied);
        if (name == null) {
          // The stored file is gone; keep what the entry recorded rather than
          // silently dropping the column.
          links.add(link);
          continue;
        }
        links.add(name);
        attachments.add(XFile(p.join(folder.path, name)));
      }
      rows.add([
        entry.deviceOwner,
        entry.userDetails,
        entry.bugTitle,
        entry.userDevice,
        entry.description,
        links.join('; '),
      ]);
    }

    final file = File(p.join(folder.path, 'feedback_export_$stamp.csv'));
    await file.writeAsString(csv.encode(rows));

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv'), ...attachments],
        subject: 'Feedback export',
      ),
    );
    return true;
  }

  /// Copies one stored attachment next to the CSV and returns its file name,
  /// reusing the copy when the same file is attached to more than one entry.
  Future<String?> _copyMedia(
    String link,
    Directory folder,
    Map<String, String> copied,
  ) async {
    final source = link.startsWith('file:')
        ? File.fromUri(Uri.parse(link))
        : File(link);
    final existing = copied[source.path];
    if (existing != null) return existing;
    if (!await source.exists()) return null;

    final name = await _uniqueName(folder, p.basename(source.path));
    await source.copy(p.join(folder.path, name));
    copied[source.path] = name;
    return name;
  }

  Future<String> _uniqueName(Directory folder, String name) async {
    var candidate = name;
    var counter = 1;
    while (await File(p.join(folder.path, candidate)).exists()) {
      final extension = p.extension(name);
      final base = p.basenameWithoutExtension(name);
      candidate = '${base}_${counter++}$extension';
    }
    return candidate;
  }
}
