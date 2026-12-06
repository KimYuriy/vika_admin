import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:vika_lib/vika_lib.dart';

class FileDownloadManager {
  static Future<void> downloadFile({required UploadedFileModel file}) async {
    String? filePath;

    if (Platform.isLinux || Platform.isMacOS || Platform.isWindows) {
      filePath = await FilePicker.platform.saveFile(
        fileName: file.name,
        dialogTitle: 'Выберите место для сохранения'
      );
      if (filePath == null) {
        return;
      }
    } else if (Platform.isAndroid || Platform.isIOS) {
      final selectedDirectory = await FilePicker.platform.getDirectoryPath();
      if (selectedDirectory == null) {
        return;
      }
      filePath = '$selectedDirectory/${file.name}';
    }
    await File(CompetitionMediaStore.instance.absolutePath(file)).copy(filePath!);
  }
}