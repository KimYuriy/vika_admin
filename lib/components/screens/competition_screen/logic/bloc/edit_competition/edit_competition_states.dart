part of "edit_competition_bloc.dart";

@freezed
class EditCompetitionStates with _$EditCompetitionStates {
  const factory EditCompetitionStates.initialState() = _InitialState;
  const factory EditCompetitionStates.loading() = _Loading;
  const factory EditCompetitionStates.dataLoaded({ required CompetitionModel competition }) = _DataLoaded;
}