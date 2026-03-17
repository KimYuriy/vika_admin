import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/condition/condition_model.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class ConditionTile extends StatelessWidget {
  final int taskID;
  final ConditionModel condition;

  const ConditionTile({
    super.key,
    required this.condition,
    required this.taskID
  });

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      leading: Checkbox(
        value: condition.passed,
        onChanged: (value) => data.onMarkCondition(taskID, condition.id, value!)
      ),
      title: Text(condition.name),
      trailing: IconButton(
        onPressed: () => data.onDeleteCondition(taskID, condition.id),
        icon: const Icon(Icons.delete, color: Colors.red)
      ),
    );
  }
}