import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class FormalBriefingField extends StatelessWidget {
  const FormalBriefingField({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Формальный брифинг',
      ),
      initialValue: data.task.formalBriefing,
      textCapitalization: TextCapitalization.sentences,
      keyboardType: TextInputType.multiline,
      maxLines: null,
      onChanged: (value) => data.onFormalBriefingChanged(data.task.id, value),
    );
  }
}
