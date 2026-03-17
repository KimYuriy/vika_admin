import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';

class EmulatorScreenArguments {
  final String className;
  final List<TaskModel> tasks;

  EmulatorScreenArguments({
    required this.className,
    required this.tasks
  });
}