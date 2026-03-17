// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ActionModel _$ActionModelFromJson(Map<String, dynamic> json) {
  return _ActionModel.fromJson(json);
}

/// @nodoc
mixin _$ActionModel {
  @HiveField(0)
  int get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String get name => throw _privateConstructorUsedError;

  /// Serializes this ActionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActionModelCopyWith<ActionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActionModelCopyWith<$Res> {
  factory $ActionModelCopyWith(
          ActionModel value, $Res Function(ActionModel) then) =
      _$ActionModelCopyWithImpl<$Res, ActionModel>;
  @useResult
  $Res call({@HiveField(0) int id, @HiveField(1) String name});
}

/// @nodoc
class _$ActionModelCopyWithImpl<$Res, $Val extends ActionModel>
    implements $ActionModelCopyWith<$Res> {
  _$ActionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ActionModelImplCopyWith<$Res>
    implements $ActionModelCopyWith<$Res> {
  factory _$$ActionModelImplCopyWith(
          _$ActionModelImpl value, $Res Function(_$ActionModelImpl) then) =
      __$$ActionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) int id, @HiveField(1) String name});
}

/// @nodoc
class __$$ActionModelImplCopyWithImpl<$Res>
    extends _$ActionModelCopyWithImpl<$Res, _$ActionModelImpl>
    implements _$$ActionModelImplCopyWith<$Res> {
  __$$ActionModelImplCopyWithImpl(
      _$ActionModelImpl _value, $Res Function(_$ActionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ActionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$ActionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 4, adapterName: "ActionModelAdapter4")
class _$ActionModelImpl implements _ActionModel {
  const _$ActionModelImpl(
      {@HiveField(0) required this.id, @HiveField(1) required this.name});

  factory _$ActionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActionModelImplFromJson(json);

  @override
  @HiveField(0)
  final int id;
  @override
  @HiveField(1)
  final String name;

  @override
  String toString() {
    return 'ActionModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of ActionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActionModelImplCopyWith<_$ActionModelImpl> get copyWith =>
      __$$ActionModelImplCopyWithImpl<_$ActionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActionModelImplToJson(
      this,
    );
  }
}

abstract class _ActionModel implements ActionModel {
  const factory _ActionModel(
      {@HiveField(0) required final int id,
      @HiveField(1) required final String name}) = _$ActionModelImpl;

  factory _ActionModel.fromJson(Map<String, dynamic> json) =
      _$ActionModelImpl.fromJson;

  @override
  @HiveField(0)
  int get id;
  @override
  @HiveField(1)
  String get name;

  /// Create a copy of ActionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActionModelImplCopyWith<_$ActionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
