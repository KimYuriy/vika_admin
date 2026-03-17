part of 'server_available_competitions_bloc.dart';

@freezed
class ServerAvailableCompetitonsEvents with _$ServerAvailableCompetitonsEvents {
  const factory ServerAvailableCompetitonsEvents.loadAllCompetitions() = _LoadAllCompetitions;
  const factory ServerAvailableCompetitonsEvents.deleteCompetition({ required int id }) = _DeleteCompetition;
  const factory ServerAvailableCompetitonsEvents.deleteAllCompetitions() = _DeleteAllCompetitions;
}