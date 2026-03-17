import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'action_model.freezed.dart';
part 'action_model.g.dart';

@freezed
class ActionModel with _$ActionModel {
  @HiveType(typeId: 4, adapterName: "ActionModelAdapter4")
  const factory ActionModel({
    @HiveField(0) required int id,
    @HiveField(1) required String name
  }) = _ActionModel;

  factory ActionModel.fromJson(Map<String, dynamic> json) => _$ActionModelFromJson(json);
}