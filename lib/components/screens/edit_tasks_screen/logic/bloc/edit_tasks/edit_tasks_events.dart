part of 'edit_tasks_bloc.dart';

@freezed
class EditTasksEvents with _$EditTasksEvents {
  const factory EditTasksEvents.setData({required List<TaskModel> tasks}) = _SetData;
  
  const factory EditTasksEvents.addTask() = _AddTask;
  const factory EditTasksEvents.deleteTask({required int id}) = _DeleteTask;

  const factory EditTasksEvents.changeTaskName({required int id, required String name}) = _ChangeTaskName;
  const factory EditTasksEvents.changeSerialNumber({required int id, required String number}) = _ChangeSerialNumber;
  const factory EditTasksEvents.changeIsEnding({required int id, required bool isEnding}) = _ChangeIsEnding;
  const factory EditTasksEvents.changeMainBriefing({required int id, required String briefing}) = _ChangeMainBriefing;
  const factory EditTasksEvents.changeAlternativeBriefing({required int id, required String briefing}) = _ChangeAlternativeBriefing;
  const factory EditTasksEvents.changeFormalBriefing({required int id, required String briefing}) = _ChangeFormalBriefing;

  const factory EditTasksEvents.addHiddenBriefing({required int id}) = _AddHiddenBriefing;
  const factory EditTasksEvents.deleteHiddenBriefing({required int id}) = _DeleteHiddenBriefing;
  const factory EditTasksEvents.changeHiddenBriefingText({required int id, required String text}) = _ChangeHiddenBriefingText;
  const factory EditTasksEvents.addHiddenImages({required int id}) = _AddHiddenImages;
  const factory EditTasksEvents.deleteHiddenImage({required int taskID, required int imageID}) = _DeleteHiddenImage;
  const factory EditTasksEvents.addHiddenAudios({required int id}) = _AddHiddenAudios;
  const factory EditTasksEvents.changeHiddenAudioName({required int taskID, required int audioID, required String name}) = _ChangeHiddenAudioName;
  const factory EditTasksEvents.deleteHiddenAudio({required int taskID, required int audioID}) = _DeleteHiddenAudio;
  const factory EditTasksEvents.changeEnemyInfo({required int id, required String info}) = _ChangeEnemyInfo;
  const factory EditTasksEvents.changeLocation({required int id, required String location}) = _ChangeLocation;
  const factory EditTasksEvents.changePassCode({required int id, required String code}) = _ChangePassCode;
  const factory EditTasksEvents.allowPassWithoutCode({required int id, required bool allow}) = _AllowPassWithoutCode;
  
  const factory EditTasksEvents.addImages({required int id}) = _AddImages;
  const factory EditTasksEvents.deleteImage({required int taskID, required int imageID}) = _DeleteImage;

  const factory EditTasksEvents.addAudios({required int id}) = _AddAudios;
  const factory EditTasksEvents.changeAudioName({required int taskID, required int audioID, required String name}) = _ChangeAudioName;
  const factory EditTasksEvents.deleteAudio({required int taskID, required int audioID}) = _DeleteAudio;

  const factory EditTasksEvents.addPreviousTask({required int taskID, required int prevTaskID}) = _AddPreviousTask;
  const factory EditTasksEvents.deletePreviousTask({required int taskID, required int prevTaskID}) = _DeletePreviousTask;

  const factory EditTasksEvents.addAction({required int id, required String action}) = _AddAction;
  const factory EditTasksEvents.editAction({required int taskID, required int actionID, required String action}) = _EditAction;
  const factory EditTasksEvents.deleteAction({required int taskID, required int actionID}) = _DeleteAction;

  const factory EditTasksEvents.checkAllConditionsRequired({required int id, required bool marked}) = _CheckAllConditionsRequired;
  const factory EditTasksEvents.addConditionFromAction({required int id, required ActionModel action}) = _AddConditionFromAction;
  const factory EditTasksEvents.markCondition({required int taskID, required int conditionID, required bool marked}) = _MarkCondition;
  const factory EditTasksEvents.deleteCondition({required int taskID, required int conditionID}) = _DeleteCondition;

  const factory EditTasksEvents.emitCurrentData({@Default(false) bool saving}) = _EmitCurrentData;

  const factory EditTasksEvents.clearData() = _ClearData;
}