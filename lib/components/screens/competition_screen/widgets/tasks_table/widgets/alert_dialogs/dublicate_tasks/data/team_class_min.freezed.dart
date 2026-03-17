// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_class_min.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TeamClassMin _$TeamClassMinFromJson(Map<String, dynamic> json) {
  return _TeamClassMin.fromJson(json);
}

/// @nodoc
mixin _$TeamClassMin {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  bool get isSelected => throw _privateConstructorUsedError;

  /// Serializes this TeamClassMin to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TeamClassMin
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TeamClassMinCopyWith<TeamClassMin> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TeamClassMinCopyWith<$Res> {
  factory $TeamClassMinCopyWith(
          TeamClassMin value, $Res Function(TeamClassMin) then) =
      _$TeamClassMinCopyWithImpl<$Res, TeamClassMin>;
  @useResult
  $Res call({int id, String name, bool isSelected});
}

/// @nodoc
class _$TeamClassMinCopyWithImpl<$Res, $Val extends TeamClassMin>
    implements $TeamClassMinCopyWith<$Res> {
  _$TeamClassMinCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TeamClassMin
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isSelected = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TeamClassMinImplCopyWith<$Res>
    implements $TeamClassMinCopyWith<$Res> {
  factory _$$TeamClassMinImplCopyWith(
          _$TeamClassMinImpl value, $Res Function(_$TeamClassMinImpl) then) =
      __$$TeamClassMinImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, bool isSelected});
}

/// @nodoc
class __$$TeamClassMinImplCopyWithImpl<$Res>
    extends _$TeamClassMinCopyWithImpl<$Res, _$TeamClassMinImpl>
    implements _$$TeamClassMinImplCopyWith<$Res> {
  __$$TeamClassMinImplCopyWithImpl(
      _$TeamClassMinImpl _value, $Res Function(_$TeamClassMinImpl) _then)
      : super(_value, _then);

  /// Create a copy of TeamClassMin
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isSelected = null,
  }) {
    return _then(_$TeamClassMinImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TeamClassMinImpl implements _TeamClassMin {
  const _$TeamClassMinImpl(
      {required this.id, required this.name, this.isSelected = false});

  factory _$TeamClassMinImpl.fromJson(Map<String, dynamic> json) =>
      _$$TeamClassMinImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  @JsonKey()
  final bool isSelected;

  @override
  String toString() {
    return 'TeamClassMin(id: $id, name: $name, isSelected: $isSelected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TeamClassMinImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, isSelected);

  /// Create a copy of TeamClassMin
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TeamClassMinImplCopyWith<_$TeamClassMinImpl> get copyWith =>
      __$$TeamClassMinImplCopyWithImpl<_$TeamClassMinImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TeamClassMinImplToJson(
      this,
    );
  }
}

abstract class _TeamClassMin implements TeamClassMin {
  const factory _TeamClassMin(
      {required final int id,
      required final String name,
      final bool isSelected}) = _$TeamClassMinImpl;

  factory _TeamClassMin.fromJson(Map<String, dynamic> json) =
      _$TeamClassMinImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  bool get isSelected;

  /// Create a copy of TeamClassMin
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TeamClassMinImplCopyWith<_$TeamClassMinImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
