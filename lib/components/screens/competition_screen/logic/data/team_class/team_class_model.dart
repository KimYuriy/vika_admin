import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';

part 'team_class_model.freezed.dart';
part 'team_class_model.g.dart';

@unfreezed
class TeamClassModel with _$TeamClassModel {
  @HiveType(typeId: 2, adapterName: "TeamClassModelAdapter2")
  factory TeamClassModel({
    @HiveField(0) required int id,
    @HiveField(1) required String name,
    @HiveField(2) required String accessCode,
    @HiveField(3) required List<TaskModel> tasks
  }) = _TeamClassModel;

  factory TeamClassModel.fromJson(Map<String, dynamic> json) => _$TeamClassModelFromJson(json);
}