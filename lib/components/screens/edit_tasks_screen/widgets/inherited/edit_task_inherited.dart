import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/action/action_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/prev_task/prev_task_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';

class EditTaskInherited extends InheritedWidget {
  final bool hasPlot;
  final List<TaskModel> allTasks;
  final TaskModel task;
  final List<PreviousTaskModel> possiblePreviousTasks;
  final List<ActionModel> possibleConditions;

  final void Function(int taskID, String serialNumber) onSerialNumberChanged;
  final void Function(int taskID, String name) onNameChanged;
  final void Function(int taskID, bool isEnding) onIsEndingChanged;
  final void Function(int taskID, String location) onLocationChanged;
  final void Function(int taskID, bool allowPassWithoutCode) onAllowPassWithoutCodeChanged;
  final void Function(int taskID, String passCode) onPassCodeChanged;
  final void Function(int taskID, String mainBriefing) onMainBriefingChanged;
  final void Function(int taskID, String alternativeBriefing) onAlternativeBriefingChanged;
  final void Function(int taskID, String formalBriefing) onFormalBriefingChanged;
  final void Function(int taskID, String enemyInfo) onEnemyInfoChanged;
  final void Function(int taskID) onAddImages;
  final void Function(int taskID, int imageID) onDeleteImage;
  final void Function(int taskID) onAddAudios;
  final void Function(int taskID, int audioID, String name) onChangeAudioName;
  final void Function(int taskID, int audioID) onDeleteAudio;
  final void Function(int taskID, String action) onAddAction;
  final void Function(int taskID, int actionID, String action) onEditAction;
  final void Function(int taskID, int actionID) onDeleteAction;
  final void Function(int taskID, int prevTaskID) onAddPreviousTask;
  final void Function(int taskID, int prevTaskID) onDeletePreviousTask;
  final void Function(int taskID, bool allConditionsRequired) onToggleAllRequired;
  final void Function(int taskID, ActionModel action) onAddCondition;
  final void Function(int taskID, int conditionID, bool marked) onMarkCondition;
  final void Function(int taskID, int conditionID) onDeleteCondition;

  const EditTaskInherited({
    super.key,
    required super.child,
    required this.onSerialNumberChanged,
    required this.onNameChanged,
    required this.onIsEndingChanged,
    required this.onLocationChanged,
    required this.onAllowPassWithoutCodeChanged,
    required this.onPassCodeChanged,
    required this.onMainBriefingChanged,
    required this.onAlternativeBriefingChanged,
    required this.onFormalBriefingChanged,
    required this.onEnemyInfoChanged,
    required this.onAddImages,
    required this.onDeleteImage,
    required this.onAddAudios,
    required this.onChangeAudioName,
    required this.onDeleteAudio,
    required this.onAddAction,
    required this.onEditAction,
    required this.onDeleteAction,
    required this.onAddPreviousTask,
    required this.onDeletePreviousTask,
    required this.onToggleAllRequired,
    required this.onAddCondition,
    required this.onMarkCondition,
    required this.onDeleteCondition,

    required this.allTasks,
    required this.task,
    required this.hasPlot,
    required this.possibleConditions,
    required this.possiblePreviousTasks
  });

  static EditTaskInherited? of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<EditTaskInherited>();

  @override
  bool updateShouldNotify(EditTaskInherited oldWidget) => true;
}