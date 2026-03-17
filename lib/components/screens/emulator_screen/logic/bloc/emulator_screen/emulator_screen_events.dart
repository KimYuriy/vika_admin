part of 'emulator_screen_bloc.dart';

@freezed
class EmulatorScreenEvents with _$EmulatorScreenEvents {
  const factory EmulatorScreenEvents.setCompetition({required List<TaskModel> tasks}) = _SetCompetition;
  const factory EmulatorScreenEvents.loadTask({required TaskModel newTask}) = _LoadTask;
  const factory EmulatorScreenEvents.finishCurrentTask({
    required TaskModel currentTask,
    required List<ConditionModel> passedActions
  }) = _FinishCurrentTask;
}