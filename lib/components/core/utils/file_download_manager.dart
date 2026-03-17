import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/uploaded_file/uploaded_file_model.dart';

class FileDownloadManager {
  static downloadFile({required UploadedFileModel file}) async {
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
    final downloadedFile = File(filePath!);
    downloadedFile.writeAsBytes(base64.decode(file.stringifiedUint8ListFile));
  }
}