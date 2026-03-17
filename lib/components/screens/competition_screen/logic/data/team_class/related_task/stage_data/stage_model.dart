import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';

part 'stage_model.freezed.dart';

@freezed
class StageModel with _$StageModel {
  const factory StageModel({
    required String location,
    required List<TaskModel> tasksForStage
  }) = _StageModel;
}