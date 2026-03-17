import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/image_tile.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class PhotosSection extends StatelessWidget {
  const PhotosSection({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          contentPadding: const EdgeInsets.all(0),
          title: const Text('Изображения (не более 2МБ каждое)'),
          trailing: IconButton(
            tooltip: 'Добавить изображения',
            onPressed: () => data.onAddImages(data.task.id),
            icon: const Icon(Icons.add),
          ),
        ),
        ...data.task.images.map((image) => ImageTile(image: image, taskID: data.task.id))
      ],
    );
  }
}
