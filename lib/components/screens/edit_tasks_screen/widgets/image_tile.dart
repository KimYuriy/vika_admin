import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:vika_admin/components/core/utils/file_download_manager.dart';
import 'package:vika_admin/components/core/widgets/image_expanded_dialog.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';
import 'package:vika_lib/vika_lib.dart';

class ImageTile extends StatelessWidget {
  final UploadedFileModel image;
  final int? taskID;
  final void Function(int imageID)? onDelete;

  const ImageTile({
    super.key,
    required this.image,
    this.taskID,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final bytes = base64Decode(image.stringifiedUint8ListFile);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 2.5),
      onTap: () => showDialog(
        context: context,
        builder: (context) => ImageExpandedDialog(source: bytes),
      ),
      leading: Image.memory(bytes),
      title: Text(image.name),
      trailing: taskID != null || onDelete != null
      ? PopupMenuButton(
        itemBuilder: (_) => [
          PopupMenuItem(
            onTap: () async {
              await FileDownloadManager.downloadFile(file: image);
            },
            child: const ListTile(
              leading: Icon(Icons.download),
              title: Text('Скачать'),
            )
          ),
          PopupMenuItem(
            onTap: () {
              if (onDelete != null) {
                onDelete!(image.id);
              } else {
                EditTaskInherited.of(context)?.onDeleteImage(taskID!, image.id);
              }
            },
            child: const ListTile(
              leading: Icon(Icons.delete, color: Colors.red),
              title: Text('Удалить'),
            )
          )
        ]
      )
      : IconButton(
        onPressed: () async {
          await FileDownloadManager.downloadFile(file: image);
        },
        icon: const Icon(Icons.download)
      )
    );
  }
}