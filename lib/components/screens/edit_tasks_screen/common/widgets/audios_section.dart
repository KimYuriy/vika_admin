import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/audio_tile.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class AudiosSection extends StatelessWidget {
  const AudiosSection({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          contentPadding: const EdgeInsets.all(0),
          title: const Text('Аудиозаписи (не более 1МБ каждая)'),
          trailing: IconButton(
            tooltip: 'Загрузить аудиозаписи',
            onPressed: () => data.onAddAudios(data.task.id),
            icon: const Icon(Icons.add),
          ),
        ),
        ...data.task.audios.map((audio) => AudioTile(audio: audio, taskID: data.task.id)),
      ],
    );
  }
}
