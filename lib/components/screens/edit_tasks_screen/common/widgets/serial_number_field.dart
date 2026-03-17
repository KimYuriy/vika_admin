import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class SerialNumberField extends StatelessWidget {
  const SerialNumberField({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Порядковый номер',
      ),
      initialValue: data.task.serialNumber,
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Обязательное поле';
        }
        return null;
      },
      onChanged: (value) => data.onSerialNumberChanged(data.task.id, value),
    );
  }
}
