import 'package:freezed_annotation/freezed_annotation.dart';

part 'competition_min_model.freezed.dart';
part 'competition_min_model.g.dart';

@freezed
class CompetitionMinModel with _$CompetitionMinModel {
  const factory CompetitionMinModel({
    required int id,
    required String name // было opsName (эндпоинт min-data)
  }) = _CompetitionMinModel;

  factory CompetitionMinModel.fromJson(Map<String, dynamic> json) => _$CompetitionMinModelFromJson(json);
}