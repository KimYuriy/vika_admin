part of "edit_competition_bloc.dart";

@freezed
class EditCompetitionEvents with _$EditCompetitionEvents {
  /// Событие загрузки данных
  const factory EditCompetitionEvents.setCompetitionModel({ CompetitionModel? data }) = _SetCompetitionModel;

  const factory EditCompetitionEvents.clearCompetitionModel() = _ClearCompetitionModel;

  // -------------------------------------------- //

  /// Событие изменения названия операции
  const factory EditCompetitionEvents.changeCompetitionName({ required String value }) = _ChangeCompetitionName;

  const factory EditCompetitionEvents.changeJudicialCode({ required int code }) = _ChangeJudicialCode;

  const factory EditCompetitionEvents.changeHasPlot({ required bool newValue }) = _ChangeHasPlot;

  const factory EditCompetitionEvents.changeEnterWithoutAccessCode({required bool value}) = _ChangeEnterWithoutAccessCode;

  // -------------------------------------------- //

  /// Событие добавления класса команд
  const factory EditCompetitionEvents.addTeamClass({ required String className }) = _AddTeamClass;

  /// Событие удаления класса команд по его индексу в массиве
  const factory EditCompetitionEvents.deleteTeamClass({ required int id }) = _DeleteTeamClass;

  /// Событие удаления всех классов команд
  const factory EditCompetitionEvents.clearTeamClasses() = _ClearTeamClasses;

  /// Событие изменения названия класса команд
  const factory EditCompetitionEvents.editTeamClass({ required String value, required String accessCode, required int id }) = _EditTeamClass;

  // -------------------------------------------- //

  const factory EditCompetitionEvents.addMultipleTasks({required int classID, required List<TaskModel> tasks}) = _AddMultipleTasks;

  const factory EditCompetitionEvents.clearTasks({required int classID}) = _ClearTasks;

  const factory EditCompetitionEvents.deleteTask({required int classID, required int id}) = _DeleteTask;

  const factory EditCompetitionEvents.dublicateTasksForClasses({
    required List<TaskModel> tasks,
    required List<TeamClassMin> selectedTeamClasses,
    required List<String> newTeamClasses
  }) = _DublicateTasksForClasses;
}