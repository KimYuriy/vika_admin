part of 'edit_tasks_bloc.dart';

@freezed
class EditTasksStates with _$EditTasksStates {
  const factory EditTasksStates.loading() = _Loading;
  const factory EditTasksStates.loaded({required List<TaskModel> tasks, @Default(false) bool saving}) = _Loaded;
}