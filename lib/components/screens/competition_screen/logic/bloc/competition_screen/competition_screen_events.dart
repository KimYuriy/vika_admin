part of 'competition_screen_bloc.dart';

@freezed
class CompetitionScreenEvents  with _$CompetitionScreenEvents {
  const factory CompetitionScreenEvents.exportCompetition({ required CompetitionModel competition }) = _ExportCompetition;
  const factory CompetitionScreenEvents.saveCompetitionLocally({ required CompetitionModel competition }) = _SaveCompetitionLocally;
  const factory CompetitionScreenEvents.uploadCompetition({ required CompetitionModel competition, @Default(false) bool saveToStorage }) = _UploadCompetition;
  const factory CompetitionScreenEvents.createTaskPDF({
    required TaskModel task,
    required bool isMain,
    required String teamClassName,
    required String competitionName
  }) = _CreatePDF;
  const factory CompetitionScreenEvents.createTeamClassPDF({
    required List<TaskModel> allTasks,
    required String teamClassName,
    required String competitionName
  }) = _CreateTeamClassPDF;
}