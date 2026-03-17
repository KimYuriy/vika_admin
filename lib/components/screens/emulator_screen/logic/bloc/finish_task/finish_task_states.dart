part of 'finish_task_bloc.dart';

@freezed
class FinishTaskStates with _$FinishTaskStates {
  const factory FinishTaskStates.loading() = _Loading;
  const factory FinishTaskStates.dataUpdated({
    required List<ConditionModel> passedActions,
    required TaskModel currentTask
  }) = _DataUpdated;
  const factory FinishTaskStates.passCodeChecked({
    required TaskModel currentTask,
    required List<ConditionModel> passedActions
  }) = _PassCodeChecked;
  const factory FinishTaskStates.passCodeFailed({
    required TaskModel currentTask,
    required List<ConditionModel> passedActions
  }) = _PassCodeFailed;
}