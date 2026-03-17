// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_class_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TeamClassModel _$TeamClassModelFromJson(Map<String, dynamic> json) {
  return _TeamClassModel.fromJson(json);
}

/// @nodoc
mixin _$TeamClassModel {
  @HiveField(0)
  int get id => throw _privateConstructorUsedError;
  @HiveField(0)
  set id(int value) => throw _privateConstructorUsedError;
  @HiveField(1)
  String get name => throw _privateConstructorUsedError;
  @HiveField(1)
  set name(String value) => throw _privateConstructorUsedError;
  @HiveField(2)
  String get accessCode => throw _privateConstructorUsedError;
  @HiveField(2)
  set accessCode(String value) => throw _privateConstructorUsedError;
  @HiveField(3)
  List<TaskModel> get tasks => throw _privateConstructorUsedError;
  @HiveField(3)
  set tasks(List<TaskModel> value) => throw _privateConstructorUsedError;

  /// Serializes this TeamClassModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TeamClassModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TeamClassModelCopyWith<TeamClassModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TeamClassModelCopyWith<$Res> {
  factory $TeamClassModelCopyWith(
          TeamClassModel value, $Res Function(TeamClassModel) then) =
      _$TeamClassModelCopyWithImpl<$Res, TeamClassModel>;
  @useResult
  $Res call(
      {@HiveField(0) int id,
      @HiveField(1) String name,
      @HiveField(2) String accessCode,
      @HiveField(3) List<TaskModel> tasks});
}

/// @nodoc
class _$TeamClassModelCopyWithImpl<$Res, $Val extends TeamClassModel>
    implements $TeamClassModelCopyWith<$Res> {
  _$TeamClassModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TeamClassModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? accessCode = null,
    Object? tasks = null,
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
      accessCode: null == accessCode
          ? _value.accessCode
          : accessCode // ignore: cast_nullable_to_non_nullable
              as String,
      tasks: null == tasks
          ? _value.tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TeamClassModelImplCopyWith<$Res>
    implements $TeamClassModelCopyWith<$Res> {
  factory _$$TeamClassModelImplCopyWith(_$TeamClassModelImpl value,
          $Res Function(_$TeamClassModelImpl) then) =
      __$$TeamClassModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int id,
      @HiveField(1) String name,
      @HiveField(2) String accessCode,
      @HiveField(3) List<TaskModel> tasks});
}

/// @nodoc
class __$$TeamClassModelImplCopyWithImpl<$Res>
    extends _$TeamClassModelCopyWithImpl<$Res, _$TeamClassModelImpl>
    implements _$$TeamClassModelImplCopyWith<$Res> {
  __$$TeamClassModelImplCopyWithImpl(
      _$TeamClassModelImpl _value, $Res Function(_$TeamClassModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TeamClassModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? accessCode = null,
    Object? tasks = null,
  }) {
    return _then(_$TeamClassModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      accessCode: null == accessCode
          ? _value.accessCode
          : accessCode // ignore: cast_nullable_to_non_nullable
              as String,
      tasks: null == tasks
          ? _value.tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 2, adapterName: "TeamClassModelAdapter2")
class _$TeamClassModelImpl implements _TeamClassModel {
  _$TeamClassModelImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) required this.name,
      @HiveField(2) required this.accessCode,
      @HiveField(3) required this.tasks});

  factory _$TeamClassModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TeamClassModelImplFromJson(json);

  @override
  @HiveField(0)
  int id;
  @override
  @HiveField(1)
  String name;
  @override
  @HiveField(2)
  String accessCode;
  @override
  @HiveField(3)
  List<TaskModel> tasks;

  @override
  String toString() {
    return 'TeamClassModel(id: $id, name: $name, accessCode: $accessCode, tasks: $tasks)';
  }

  /// Create a copy of TeamClassModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TeamClassModelImplCopyWith<_$TeamClassModelImpl> get copyWith =>
      __$$TeamClassModelImplCopyWithImpl<_$TeamClassModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TeamClassModelImplToJson(
      this,
    );
  }
}

abstract class _TeamClassModel implements TeamClassModel {
  factory _TeamClassModel(
      {@HiveField(0) required int id,
      @HiveField(1) required String name,
      @HiveField(2) required String accessCode,
      @HiveField(3) required List<TaskModel> tasks}) = _$TeamClassModelImpl;

  factory _TeamClassModel.fromJson(Map<String, dynamic> json) =
      _$TeamClassModelImpl.fromJson;

  @override
  @HiveField(0)
  int get id;
  @HiveField(0)
  set id(int value);
  @override
  @HiveField(1)
  String get name;
  @HiveField(1)
  set name(String value);
  @override
  @HiveField(2)
  String get accessCode;
  @HiveField(2)
  set accessCode(String value);
  @override
  @HiveField(3)
  List<TaskModel> get tasks;
  @HiveField(3)
  set tasks(List<TaskModel> value);

  /// Create a copy of TeamClassModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TeamClassModelImplCopyWith<_$TeamClassModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
