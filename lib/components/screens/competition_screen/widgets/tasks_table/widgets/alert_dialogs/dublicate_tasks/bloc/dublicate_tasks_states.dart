part of 'dublicate_tasks_bloc.dart';

@freezed
class DublicateTasksStates with _$DublicateTasksStates {
  const factory DublicateTasksStates.loading() = _Loading;
  const factory DublicateTasksStates.dataUpdated({
    required List<TaskModel> tasks,
    required List<TeamClassMin> teamClasses,
    @Default([]) List<TeamClassMin> newTeamClasses
  }) = _DataUpdated;
}