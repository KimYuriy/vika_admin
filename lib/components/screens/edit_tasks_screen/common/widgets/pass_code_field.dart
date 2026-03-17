import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class PassCodeField extends StatelessWidget {
  const PassCodeField({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return TextFormField(
      initialValue: data.task.passCode,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Код завершения упражнения',
      ),
      keyboardType: TextInputType.number,
      onChanged: (value) => data.onPassCodeChanged(data.task.id, value),
    );
  }
}
