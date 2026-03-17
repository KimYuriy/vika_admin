import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class AlternativeBriefingField extends StatelessWidget {
  const AlternativeBriefingField({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Брифинг после смены статуса',
      ),
      initialValue: data.task.alternativeBriefing,
      textCapitalization: TextCapitalization.sentences,
      keyboardType: TextInputType.multiline,
      maxLines: null,
      onChanged: (value) => data.onAlternativeBriefingChanged(data.task.id, value)
    );
  }
}
