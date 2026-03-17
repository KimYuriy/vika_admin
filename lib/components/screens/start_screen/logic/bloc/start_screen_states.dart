part of 'start_screen_bloc.dart';

@freezed
class StartScreenStates with _$StartScreenStates {
  const factory StartScreenStates.initialState() = _InitialState;
  const factory StartScreenStates.readingFile() = _ReadingFile;
  const factory StartScreenStates.loading() = _Loading;
  const factory StartScreenStates.downloadingCompetition() = _DownloadingCompetition;
  const factory StartScreenStates.competitionLoaded({ required CompetitionModel? competition }) = _CompetitionLoaded;
  const factory StartScreenStates.errorLoadingCompetition() = _ErrorLoadingCompetition;
  const factory StartScreenStates.loadingFromAppMemory() = _LoadingFromAppMemory;
  const factory StartScreenStates.errorLoadingFromAppMemory() = _ErrorLoadingFromAppMemory;
}