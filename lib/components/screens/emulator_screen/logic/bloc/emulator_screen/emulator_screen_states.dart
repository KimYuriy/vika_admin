part of 'emulator_screen_bloc.dart';

@freezed
class EmulatorScreenStates with _$EmulatorScreenStates {
  const factory EmulatorScreenStates.loading() = _Loading;
  const factory EmulatorScreenStates.loaded({required TaskModel task}) = _Loaded;
  const factory EmulatorScreenStates.errorLoading({required TaskModel task}) = _ErrorLoading;
  const factory EmulatorScreenStates.searchingNext() = _SearchingNext;
}