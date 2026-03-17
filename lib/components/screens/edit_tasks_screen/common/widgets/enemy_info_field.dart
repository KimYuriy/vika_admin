import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class EnemyInfoField extends StatelessWidget {
  const EnemyInfoField({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Информация о противнике',
      ),
      initialValue: data.task.enemyInfo,
      textCapitalization: TextCapitalization.sentences,
      keyboardType: TextInputType.multiline,
      maxLines: null,
      onChanged: (value) => data.onEnemyInfoChanged(data.task.id, value),
    );
  }
}
