part of 'dublicate_tasks_bloc.dart';

@freezed
class DublicateTasksEvents with _$DublicateTasksEvents {
  const factory DublicateTasksEvents.setData({ required List<TaskModel> tasks, required List<TeamClassMin> teamClasses }) = _SetData;
  const factory DublicateTasksEvents.checkTeamClass({ required int id, required bool newValue }) = _CheckTeamClass;
  const factory DublicateTasksEvents.addNewTeamClass({ required String className }) = _AddNewTeamClass;
  const factory DublicateTasksEvents.deleteNewTeamClass({ required int id }) = _DeleteNewTeamClass;
  const factory DublicateTasksEvents.resetData() = _ResetData;
}