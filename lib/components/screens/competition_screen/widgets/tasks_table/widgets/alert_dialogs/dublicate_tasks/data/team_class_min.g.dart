// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_class_min.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TeamClassMinImpl _$$TeamClassMinImplFromJson(Map<String, dynamic> json) =>
    _$TeamClassMinImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      isSelected: json['isSelected'] as bool? ?? false,
    );

Map<String, dynamic> _$$TeamClassMinImplToJson(_$TeamClassMinImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isSelected': instance.isSelected,
    };
