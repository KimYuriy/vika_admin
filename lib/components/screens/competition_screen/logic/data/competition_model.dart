import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/team_class_model.dart';

part 'competition_model.freezed.dart';
part 'competition_model.g.dart';

@unfreezed
class CompetitionModel with _$CompetitionModel {
  @HiveType(typeId: 1, adapterName: "CompetitionModelAdapter1")
  factory CompetitionModel({
    @HiveField(0) required int id,
    @HiveField(1) @Default('') String name,
    @HiveField(2) @Default([]) List<TeamClassModel> teamClasses,
    @HiveField(3) @Default(false) bool hasPlot,
    @HiveField(4) @Default(null) int? judicialCode,
    @HiveField(5) @Default(false) bool enterWithoutTeamAccessCode
  }) = _CompetitionModel;

  factory CompetitionModel.fromJson(Map<String, dynamic> json) => _$CompetitionModelFromJson(json);
}