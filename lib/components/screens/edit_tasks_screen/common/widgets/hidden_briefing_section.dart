import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/audio_tile.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/image_tile.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class HiddenBriefingSection extends StatelessWidget {
  const HiddenBriefingSection({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    final hidden = data.task.hiddenBriefing;
    if (hidden == null) {
      return Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: () => data.onAddHiddenBriefing(data.task.id),
          icon: const Icon(Icons.visibility_off_outlined),
          label: const Text('Добавить скрытый брифинг'),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Скрытый брифинг',
          ),
          initialValue: hidden.text,
          textCapitalization: TextCapitalization.sentences,
          keyboardType: TextInputType.multiline,
          maxLines: null,
          onChanged: (value) => data.onHiddenBriefingTextChanged(data.task.id, value),
        ),
        const SizedBox(height: 10),
        ListTile(
          contentPadding: const EdgeInsets.all(0),
          title: const Text('Изображения скрытого брифинга (не более 2МБ каждое)'),
          trailing: IconButton(
            tooltip: 'Добавить изображения',
            onPressed: () => data.onAddHiddenImages(data.task.id),
            icon: const Icon(Icons.add),
          ),
        ),
        ...hidden.images.map((image) => ImageTile(
          image: image,
          taskID: data.task.id,
          onDelete: (imageID) => data.onDeleteHiddenImage(data.task.id, imageID),
        )),
        ListTile(
          contentPadding: const EdgeInsets.all(0),
          title: const Text('Аудиозаписи скрытого брифинга (не более 1МБ каждая)'),
          trailing: IconButton(
            tooltip: 'Загрузить аудиозаписи',
            onPressed: () => data.onAddHiddenAudios(data.task.id),
            icon: const Icon(Icons.add),
          ),
        ),
        ...hidden.audios.map((audio) => AudioTile(
          audio: audio,
          taskID: data.task.id,
          onNameChanged: (audioID, name) => data.onChangeHiddenAudioName(data.task.id, audioID, name),
          onDelete: (audioID) => data.onDeleteHiddenAudio(data.task.id, audioID),
        )),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => data.onDeleteHiddenBriefing(data.task.id),
            icon: const Icon(Icons.delete, color: Colors.red),
            label: const Text('Удалить скрытый брифинг'),
          ),
        ),
      ],
    );
  }
}
