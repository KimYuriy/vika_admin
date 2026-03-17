// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'competition_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CompetitionModel _$CompetitionModelFromJson(Map<String, dynamic> json) {
  return _CompetitionModel.fromJson(json);
}

/// @nodoc
mixin _$CompetitionModel {
  @HiveField(0)
  int get id => throw _privateConstructorUsedError;
  @HiveField(0)
  set id(int value) => throw _privateConstructorUsedError;
  @HiveField(1)
  String get name => throw _privateConstructorUsedError;
  @HiveField(1)
  set name(String value) => throw _privateConstructorUsedError;
  @HiveField(2)
  List<TeamClassModel> get teamClasses => throw _privateConstructorUsedError;
  @HiveField(2)
  set teamClasses(List<TeamClassModel> value) =>
      throw _privateConstructorUsedError;
  @HiveField(3)
  bool get hasPlot => throw _privateConstructorUsedError;
  @HiveField(3)
  set hasPlot(bool value) => throw _privateConstructorUsedError;
  @HiveField(4)
  int? get judicialCode => throw _privateConstructorUsedError;
  @HiveField(4)
  set judicialCode(int? value) => throw _privateConstructorUsedError;
  @HiveField(5)
  bool get enterWithoutTeamAccessCode => throw _privateConstructorUsedError;
  @HiveField(5)
  set enterWithoutTeamAccessCode(bool value) =>
      throw _privateConstructorUsedError;

  /// Serializes this CompetitionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CompetitionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompetitionModelCopyWith<CompetitionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompetitionModelCopyWith<$Res> {
  factory $CompetitionModelCopyWith(
          CompetitionModel value, $Res Function(CompetitionModel) then) =
      _$CompetitionModelCopyWithImpl<$Res, CompetitionModel>;
  @useResult
  $Res call(
      {@HiveField(0) int id,
      @HiveField(1) String name,
      @HiveField(2) List<TeamClassModel> teamClasses,
      @HiveField(3) bool hasPlot,
      @HiveField(4) int? judicialCode,
      @HiveField(5) bool enterWithoutTeamAccessCode});
}

/// @nodoc
class _$CompetitionModelCopyWithImpl<$Res, $Val extends CompetitionModel>
    implements $CompetitionModelCopyWith<$Res> {
  _$CompetitionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CompetitionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? teamClasses = null,
    Object? hasPlot = null,
    Object? judicialCode = freezed,
    Object? enterWithoutTeamAccessCode = null,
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
      teamClasses: null == teamClasses
          ? _value.teamClasses
          : teamClasses // ignore: cast_nullable_to_non_nullable
              as List<TeamClassModel>,
      hasPlot: null == hasPlot
          ? _value.hasPlot
          : hasPlot // ignore: cast_nullable_to_non_nullable
              as bool,
      judicialCode: freezed == judicialCode
          ? _value.judicialCode
          : judicialCode // ignore: cast_nullable_to_non_nullable
              as int?,
      enterWithoutTeamAccessCode: null == enterWithoutTeamAccessCode
          ? _value.enterWithoutTeamAccessCode
          : enterWithoutTeamAccessCode // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompetitionModelImplCopyWith<$Res>
    implements $CompetitionModelCopyWith<$Res> {
  factory _$$CompetitionModelImplCopyWith(_$CompetitionModelImpl value,
          $Res Function(_$CompetitionModelImpl) then) =
      __$$CompetitionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int id,
      @HiveField(1) String name,
      @HiveField(2) List<TeamClassModel> teamClasses,
      @HiveField(3) bool hasPlot,
      @HiveField(4) int? judicialCode,
      @HiveField(5) bool enterWithoutTeamAccessCode});
}

/// @nodoc
class __$$CompetitionModelImplCopyWithImpl<$Res>
    extends _$CompetitionModelCopyWithImpl<$Res, _$CompetitionModelImpl>
    implements _$$CompetitionModelImplCopyWith<$Res> {
  __$$CompetitionModelImplCopyWithImpl(_$CompetitionModelImpl _value,
      $Res Function(_$CompetitionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CompetitionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? teamClasses = null,
    Object? hasPlot = null,
    Object? judicialCode = freezed,
    Object? enterWithoutTeamAccessCode = null,
  }) {
    return _then(_$CompetitionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      teamClasses: null == teamClasses
          ? _value.teamClasses
          : teamClasses // ignore: cast_nullable_to_non_nullable
              as List<TeamClassModel>,
      hasPlot: null == hasPlot
          ? _value.hasPlot
          : hasPlot // ignore: cast_nullable_to_non_nullable
              as bool,
      judicialCode: freezed == judicialCode
          ? _value.judicialCode
          : judicialCode // ignore: cast_nullable_to_non_nullable
              as int?,
      enterWithoutTeamAccessCode: null == enterWithoutTeamAccessCode
          ? _value.enterWithoutTeamAccessCode
          : enterWithoutTeamAccessCode // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 1, adapterName: "CompetitionModelAdapter1")
class _$CompetitionModelImpl implements _CompetitionModel {
  _$CompetitionModelImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) this.name = '',
      @HiveField(2) this.teamClasses = const [],
      @HiveField(3) this.hasPlot = false,
      @HiveField(4) this.judicialCode = null,
      @HiveField(5) this.enterWithoutTeamAccessCode = false});

  factory _$CompetitionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompetitionModelImplFromJson(json);

  @override
  @HiveField(0)
  int id;
  @override
  @JsonKey()
  @HiveField(1)
  String name;
  @override
  @JsonKey()
  @HiveField(2)
  List<TeamClassModel> teamClasses;
  @override
  @JsonKey()
  @HiveField(3)
  bool hasPlot;
  @override
  @JsonKey()
  @HiveField(4)
  int? judicialCode;
  @override
  @JsonKey()
  @HiveField(5)
  bool enterWithoutTeamAccessCode;

  @override
  String toString() {
    return 'CompetitionModel(id: $id, name: $name, teamClasses: $teamClasses, hasPlot: $hasPlot, judicialCode: $judicialCode, enterWithoutTeamAccessCode: $enterWithoutTeamAccessCode)';
  }

  /// Create a copy of CompetitionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompetitionModelImplCopyWith<_$CompetitionModelImpl> get copyWith =>
      __$$CompetitionModelImplCopyWithImpl<_$CompetitionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompetitionModelImplToJson(
      this,
    );
  }
}

abstract class _CompetitionModel implements CompetitionModel {
  factory _CompetitionModel(
      {@HiveField(0) required int id,
      @HiveField(1) String name,
      @HiveField(2) List<TeamClassModel> teamClasses,
      @HiveField(3) bool hasPlot,
      @HiveField(4) int? judicialCode,
      @HiveField(5) bool enterWithoutTeamAccessCode}) = _$CompetitionModelImpl;

  factory _CompetitionModel.fromJson(Map<String, dynamic> json) =
      _$CompetitionModelImpl.fromJson;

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
  List<TeamClassModel> get teamClasses;
  @HiveField(2)
  set teamClasses(List<TeamClassModel> value);
  @override
  @HiveField(3)
  bool get hasPlot;
  @HiveField(3)
  set hasPlot(bool value);
  @override
  @HiveField(4)
  int? get judicialCode;
  @HiveField(4)
  set judicialCode(int? value);
  @override
  @HiveField(5)
  bool get enterWithoutTeamAccessCode;
  @HiveField(5)
  set enterWithoutTeamAccessCode(bool value);

  /// Create a copy of CompetitionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompetitionModelImplCopyWith<_$CompetitionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
