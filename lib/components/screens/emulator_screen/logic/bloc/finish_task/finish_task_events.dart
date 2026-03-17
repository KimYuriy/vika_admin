part of 'finish_task_bloc.dart';

@freezed
class FinishTaskEvents with _$FinishTaskEvents {
  const factory FinishTaskEvents.setCurrentTask({ required TaskModel currentTask, @Default(null) List<ConditionModel>? passedActions }) = _SetCurrentTask;
  const factory FinishTaskEvents.clickAction({ required int id, required bool newValue }) = _ClickAction;
  const factory FinishTaskEvents.checkPassCode({ required String passCode }) = _CheckPassCode;
}