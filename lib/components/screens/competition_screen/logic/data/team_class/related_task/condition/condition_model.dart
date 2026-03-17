import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'condition_model.freezed.dart';
part 'condition_model.g.dart';

@freezed
class ConditionModel with _$ConditionModel {
  @HiveType(typeId: 5, adapterName: "ConditionModelAdapter5")
  const factory ConditionModel({
    @HiveField(0) required int id,
    @HiveField(1) required String name,
    @HiveField(2) @Default(false) bool passed
  }) = _ConditionModel;

  factory ConditionModel.fromJson(Map<String, dynamic> json) => _$ConditionModelFromJson(json);
}