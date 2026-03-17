class EditTaskScreenArguments {
  final bool hasPlot;
  final int teamClassID;
  final String className;
  final int? taskID;

  EditTaskScreenArguments({
    required this.className,
    required this.teamClassID,
    required this.hasPlot,
    this.taskID
  });
}