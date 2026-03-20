import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_lib/vika_lib.dart';

part 'stage_model.freezed.dart';

@freezed
class StageModel with _$StageModel {
  const factory StageModel({
    required String location,
    required List<TaskModel> tasksForStage
  }) = _StageModel;
}