part of 'local_saved_competitions_bloc.dart';

@freezed
class LocalSavedCompetitionsEvents with _$LocalSavedCompetitionsEvents {
  const factory LocalSavedCompetitionsEvents.loadSavedCompetitions() = _LoadSavedCompetitions;  
  const factory LocalSavedCompetitionsEvents.deleteSelectedCompetitions({ required int id }) = _DeleteSelectedCompetitions;
  const factory LocalSavedCompetitionsEvents.deleteAllCompetitions() = _DeleteAllCompetitions;
}