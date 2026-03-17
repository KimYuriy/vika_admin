part of 'server_available_competitions_bloc.dart';

@freezed
class ServerAvailableCompetitionsStates with _$ServerAvailableCompetitionsStates {
  const factory ServerAvailableCompetitionsStates.loading() = _Loading;
  const factory ServerAvailableCompetitionsStates.competitionsLoaded({ required List<CompetitionMinModel> competitions }) = _CompetitionsLoaded;
  const factory ServerAvailableCompetitionsStates.error({required String message}) = _Error;
}