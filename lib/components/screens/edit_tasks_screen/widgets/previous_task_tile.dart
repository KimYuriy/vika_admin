import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/prev_task/prev_task_model.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class PreviousTaskTile extends StatelessWidget {
  final int taskID;
  final PreviousTaskModel previousTask;

  const PreviousTaskTile({
    super.key,
    required this.previousTask,
    required this.taskID
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      title: Text(previousTask.name),
      trailing: IconButton(
        onPressed: () => EditTaskInherited.of(context)!.onDeletePreviousTask(taskID, previousTask.id),
        icon: const Icon(Icons.delete, color: Colors.red)
      ),
    );
  }
}