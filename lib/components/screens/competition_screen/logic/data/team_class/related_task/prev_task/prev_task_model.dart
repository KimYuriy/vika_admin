import 'package:freezed_annotation/freezed_annotation.dart';

part 'prev_task_model.freezed.dart';

@freezed
class PreviousTaskModel with _$PreviousTaskModel {
  const factory PreviousTaskModel({
    required int id,
    required String name,
    required String serialNumber
  }) = _PreviousTaskModel;
}