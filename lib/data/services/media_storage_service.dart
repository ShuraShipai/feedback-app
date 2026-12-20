import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class MediaStorageService {
  Future<List<String>> save(List<XFile> files) async {
    final support = await getApplicationSupportDirectory();
    final folder = Directory(p.join(support.path, 'feedback_media'));
    await folder.create(recursive: true);

    final links = <String>[];
    for (var i = 0; i < files.length; i++) {
      final source = files[i];
      final extension = p.extension(source.name).isNotEmpty
          ? p.extension(source.name)
          : p.extension(source.path);
      final destination = p.join(
        folder.path,
        '${DateTime.now().microsecondsSinceEpoch}_$i$extension',
      );
      await File(source.path).copy(destination);
      links.add(Uri.file(destination).toString());
    }
    return links;
  }
}
