import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class AllowPassWithoutCodeCheckbox extends StatelessWidget {
  const AllowPassWithoutCodeCheckbox({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return CheckboxListTile(
      contentPadding: const EdgeInsets.all(0),
      title: const Text('Разрешить завершение без кода'),
      value: data.task.allowPassWithoutCode,
      onChanged: (v) => data.onAllowPassWithoutCodeChanged(data.task.id, v!),
    );
  }
}