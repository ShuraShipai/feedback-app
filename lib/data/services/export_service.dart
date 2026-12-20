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
    final rows = <List<dynamic>>[
      [
        'Device Owner',
        'User Details',
        'Bug/Issue',
        'User Device',
        'Description',
        'Media Links',
      ],
      ...entries.map(
        (entry) => [
          entry.deviceOwner,
          entry.userDetails,
          entry.bugTitle,
          entry.userDevice,
          entry.description,
          entry.mediaLinks.join('; '),
        ],
      ),
    ];
    final directory = await getApplicationDocumentsDirectory();
    final file = File(
      p.join(
        directory.path,
        'feedback_export_${DateTime.now().millisecondsSinceEpoch}.csv',
      ),
    );
    await file.writeAsString(csv.encode(rows));
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: 'Feedback export',
      ),
    );
    return true;
  }
}
