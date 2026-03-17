import 'package:freezed_annotation/freezed_annotation.dart';

part 'team_class_min.freezed.dart';
part 'team_class_min.g.dart';

@freezed
class TeamClassMin with _$TeamClassMin {
  const factory TeamClassMin({
    required int id,
    required String name,
    @Default(false) bool isSelected
  }) = _TeamClassMin;

  factory TeamClassMin.fromJson(Map<String, dynamic> json) => _$TeamClassMinFromJson(json);
}