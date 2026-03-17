part of 'start_screen_bloc.dart';

@freezed
class StartScreenEvents with _$StartScreenEvents {
  const factory StartScreenEvents.loadCompetitionFromStorage() = _LoadCompetitionFromStorage;
  const factory StartScreenEvents.downloadCompetition({ required int id }) = _DownloadCompetition;
  const factory StartScreenEvents.loadCompetitionFromAppMemory({ required int id }) = _LoadCompetitionFromAppMemory;
  const factory StartScreenEvents.createEmptyCompetition() = _CreateEmptyCompetition;
}