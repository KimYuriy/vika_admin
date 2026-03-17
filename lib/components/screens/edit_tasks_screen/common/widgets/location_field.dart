import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class LocationField extends StatelessWidget {
  const LocationField({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return TextFormField(
      initialValue: data.task.location,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Галерея',
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Обязательное поле';
        }
        return null;
      },
      onChanged: (value) => data.onLocationChanged(data.task.id, value),
    );
  }
}
