part of 'local_saved_competitions_bloc.dart';

@freezed
class LocalSavedCompetitionsStates with _$LocalSavedCompetitionsStates {
  const factory LocalSavedCompetitionsStates.loading() = _Loading;
  const factory LocalSavedCompetitionsStates.competitionsLoaded({ required List<CompetitionMinModel> competitions }) = _CompetitionsLoaded;
  const factory LocalSavedCompetitionsStates.error({required String message}) = _Error;
}