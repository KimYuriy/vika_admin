// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TaskModel _$TaskModelFromJson(Map<String, dynamic> json) {
  return _TaskModel.fromJson(json);
}

/// @nodoc
mixin _$TaskModel {
  @HiveField(0)
  int get id => throw _privateConstructorUsedError;
  @HiveField(0)
  set id(int value) => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get name => throw _privateConstructorUsedError;
  @HiveField(1)
  set name(String? value) => throw _privateConstructorUsedError;
  @HiveField(2)
  bool get isEnding => throw _privateConstructorUsedError;
  @HiveField(2)
  set isEnding(bool value) => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get serialNumber => throw _privateConstructorUsedError;
  @HiveField(3)
  set serialNumber(String? value) => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get location => throw _privateConstructorUsedError;
  @HiveField(4)
  set location(String? value) => throw _privateConstructorUsedError;
  @HiveField(5)
  String? get enemyInfo => throw _privateConstructorUsedError;
  @HiveField(5)
  set enemyInfo(String? value) => throw _privateConstructorUsedError;
  @HiveField(6)
  String? get mainBriefing => throw _privateConstructorUsedError;
  @HiveField(6)
  set mainBriefing(String? value) => throw _privateConstructorUsedError;
  @HiveField(7)
  String? get alternativeBriefing => throw _privateConstructorUsedError;
  @HiveField(7)
  set alternativeBriefing(String? value) => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get passCode => throw _privateConstructorUsedError;
  @HiveField(8)
  set passCode(String? value) => throw _privateConstructorUsedError;
  @HiveField(9)
  List<int> get previousTasksIDs => throw _privateConstructorUsedError;
  @HiveField(9)
  set previousTasksIDs(List<int> value) => throw _privateConstructorUsedError;
  @HiveField(10)
  List<ActionModel> get actions => throw _privateConstructorUsedError;
  @HiveField(10)
  set actions(List<ActionModel> value) => throw _privateConstructorUsedError;
  @HiveField(11)
  List<ConditionModel> get conditions => throw _privateConstructorUsedError;
  @HiveField(11)
  set conditions(List<ConditionModel> value) =>
      throw _privateConstructorUsedError;
  @HiveField(12)
  bool get allConditionsRequired => throw _privateConstructorUsedError;
  @HiveField(12)
  set allConditionsRequired(bool value) => throw _privateConstructorUsedError;
  @HiveField(13)
  List<UploadedFileModel> get images => throw _privateConstructorUsedError;
  @HiveField(13)
  set images(List<UploadedFileModel> value) =>
      throw _privateConstructorUsedError;
  @HiveField(14)
  bool get allowPassWithoutCode => throw _privateConstructorUsedError;
  @HiveField(14)
  set allowPassWithoutCode(bool value) => throw _privateConstructorUsedError;
  @HiveField(15)
  String? get formalBriefing => throw _privateConstructorUsedError;
  @HiveField(15)
  set formalBriefing(String? value) => throw _privateConstructorUsedError;
  @HiveField(16)
  List<UploadedFileModel> get audios => throw _privateConstructorUsedError;
  @HiveField(16)
  set audios(List<UploadedFileModel> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this TaskModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskModelCopyWith<TaskModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskModelCopyWith<$Res> {
  factory $TaskModelCopyWith(TaskModel value, $Res Function(TaskModel) then) =
      _$TaskModelCopyWithImpl<$Res, TaskModel>;
  @useResult
  $Res call(
      {@HiveField(0) int id,
      @HiveField(1) String? name,
      @HiveField(2) bool isEnding,
      @HiveField(3) String? serialNumber,
      @HiveField(4) String? location,
      @HiveField(5) String? enemyInfo,
      @HiveField(6) String? mainBriefing,
      @HiveField(7) String? alternativeBriefing,
      @HiveField(8) String? passCode,
      @HiveField(9) List<int> previousTasksIDs,
      @HiveField(10) List<ActionModel> actions,
      @HiveField(11) List<ConditionModel> conditions,
      @HiveField(12) bool allConditionsRequired,
      @HiveField(13) List<UploadedFileModel> images,
      @HiveField(14) bool allowPassWithoutCode,
      @HiveField(15) String? formalBriefing,
      @HiveField(16) List<UploadedFileModel> audios});
}

/// @nodoc
class _$TaskModelCopyWithImpl<$Res, $Val extends TaskModel>
    implements $TaskModelCopyWith<$Res> {
  _$TaskModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? isEnding = null,
    Object? serialNumber = freezed,
    Object? location = freezed,
    Object? enemyInfo = freezed,
    Object? mainBriefing = freezed,
    Object? alternativeBriefing = freezed,
    Object? passCode = freezed,
    Object? previousTasksIDs = null,
    Object? actions = null,
    Object? conditions = null,
    Object? allConditionsRequired = null,
    Object? images = null,
    Object? allowPassWithoutCode = null,
    Object? formalBriefing = freezed,
    Object? audios = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      isEnding: null == isEnding
          ? _value.isEnding
          : isEnding // ignore: cast_nullable_to_non_nullable
              as bool,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      enemyInfo: freezed == enemyInfo
          ? _value.enemyInfo
          : enemyInfo // ignore: cast_nullable_to_non_nullable
              as String?,
      mainBriefing: freezed == mainBriefing
          ? _value.mainBriefing
          : mainBriefing // ignore: cast_nullable_to_non_nullable
              as String?,
      alternativeBriefing: freezed == alternativeBriefing
          ? _value.alternativeBriefing
          : alternativeBriefing // ignore: cast_nullable_to_non_nullable
              as String?,
      passCode: freezed == passCode
          ? _value.passCode
          : passCode // ignore: cast_nullable_to_non_nullable
              as String?,
      previousTasksIDs: null == previousTasksIDs
          ? _value.previousTasksIDs
          : previousTasksIDs // ignore: cast_nullable_to_non_nullable
              as List<int>,
      actions: null == actions
          ? _value.actions
          : actions // ignore: cast_nullable_to_non_nullable
              as List<ActionModel>,
      conditions: null == conditions
          ? _value.conditions
          : conditions // ignore: cast_nullable_to_non_nullable
              as List<ConditionModel>,
      allConditionsRequired: null == allConditionsRequired
          ? _value.allConditionsRequired
          : allConditionsRequired // ignore: cast_nullable_to_non_nullable
              as bool,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<UploadedFileModel>,
      allowPassWithoutCode: null == allowPassWithoutCode
          ? _value.allowPassWithoutCode
          : allowPassWithoutCode // ignore: cast_nullable_to_non_nullable
              as bool,
      formalBriefing: freezed == formalBriefing
          ? _value.formalBriefing
          : formalBriefing // ignore: cast_nullable_to_non_nullable
              as String?,
      audios: null == audios
          ? _value.audios
          : audios // ignore: cast_nullable_to_non_nullable
              as List<UploadedFileModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TaskModelImplCopyWith<$Res>
    implements $TaskModelCopyWith<$Res> {
  factory _$$TaskModelImplCopyWith(
          _$TaskModelImpl value, $Res Function(_$TaskModelImpl) then) =
      __$$TaskModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int id,
      @HiveField(1) String? name,
      @HiveField(2) bool isEnding,
      @HiveField(3) String? serialNumber,
      @HiveField(4) String? location,
      @HiveField(5) String? enemyInfo,
      @HiveField(6) String? mainBriefing,
      @HiveField(7) String? alternativeBriefing,
      @HiveField(8) String? passCode,
      @HiveField(9) List<int> previousTasksIDs,
      @HiveField(10) List<ActionModel> actions,
      @HiveField(11) List<ConditionModel> conditions,
      @HiveField(12) bool allConditionsRequired,
      @HiveField(13) List<UploadedFileModel> images,
      @HiveField(14) bool allowPassWithoutCode,
      @HiveField(15) String? formalBriefing,
      @HiveField(16) List<UploadedFileModel> audios});
}

/// @nodoc
class __$$TaskModelImplCopyWithImpl<$Res>
    extends _$TaskModelCopyWithImpl<$Res, _$TaskModelImpl>
    implements _$$TaskModelImplCopyWith<$Res> {
  __$$TaskModelImplCopyWithImpl(
      _$TaskModelImpl _value, $Res Function(_$TaskModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? isEnding = null,
    Object? serialNumber = freezed,
    Object? location = freezed,
    Object? enemyInfo = freezed,
    Object? mainBriefing = freezed,
    Object? alternativeBriefing = freezed,
    Object? passCode = freezed,
    Object? previousTasksIDs = null,
    Object? actions = null,
    Object? conditions = null,
    Object? allConditionsRequired = null,
    Object? images = null,
    Object? allowPassWithoutCode = null,
    Object? formalBriefing = freezed,
    Object? audios = null,
  }) {
    return _then(_$TaskModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      isEnding: null == isEnding
          ? _value.isEnding
          : isEnding // ignore: cast_nullable_to_non_nullable
              as bool,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      enemyInfo: freezed == enemyInfo
          ? _value.enemyInfo
          : enemyInfo // ignore: cast_nullable_to_non_nullable
              as String?,
      mainBriefing: freezed == mainBriefing
          ? _value.mainBriefing
          : mainBriefing // ignore: cast_nullable_to_non_nullable
              as String?,
      alternativeBriefing: freezed == alternativeBriefing
          ? _value.alternativeBriefing
          : alternativeBriefing // ignore: cast_nullable_to_non_nullable
              as String?,
      passCode: freezed == passCode
          ? _value.passCode
          : passCode // ignore: cast_nullable_to_non_nullable
              as String?,
      previousTasksIDs: null == previousTasksIDs
          ? _value.previousTasksIDs
          : previousTasksIDs // ignore: cast_nullable_to_non_nullable
              as List<int>,
      actions: null == actions
          ? _value.actions
          : actions // ignore: cast_nullable_to_non_nullable
              as List<ActionModel>,
      conditions: null == conditions
          ? _value.conditions
          : conditions // ignore: cast_nullable_to_non_nullable
              as List<ConditionModel>,
      allConditionsRequired: null == allConditionsRequired
          ? _value.allConditionsRequired
          : allConditionsRequired // ignore: cast_nullable_to_non_nullable
              as bool,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<UploadedFileModel>,
      allowPassWithoutCode: null == allowPassWithoutCode
          ? _value.allowPassWithoutCode
          : allowPassWithoutCode // ignore: cast_nullable_to_non_nullable
              as bool,
      formalBriefing: freezed == formalBriefing
          ? _value.formalBriefing
          : formalBriefing // ignore: cast_nullable_to_non_nullable
              as String?,
      audios: null == audios
          ? _value.audios
          : audios // ignore: cast_nullable_to_non_nullable
              as List<UploadedFileModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 3, adapterName: "TaskModelAdapter3")
class _$TaskModelImpl implements _TaskModel {
  _$TaskModelImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) this.name = null,
      @HiveField(2) this.isEnding = false,
      @HiveField(3) this.serialNumber = null,
      @HiveField(4) this.location = null,
      @HiveField(5) this.enemyInfo = null,
      @HiveField(6) this.mainBriefing = null,
      @HiveField(7) this.alternativeBriefing = null,
      @HiveField(8) this.passCode = null,
      @HiveField(9) this.previousTasksIDs = const [],
      @HiveField(10) this.actions = const [],
      @HiveField(11) this.conditions = const [],
      @HiveField(12) this.allConditionsRequired = false,
      @HiveField(13) this.images = const [],
      @HiveField(14) this.allowPassWithoutCode = false,
      @HiveField(15) this.formalBriefing = null,
      @HiveField(16) this.audios = const []});

  factory _$TaskModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskModelImplFromJson(json);

  @override
  @HiveField(0)
  int id;
  @override
  @JsonKey()
  @HiveField(1)
  String? name;
  @override
  @JsonKey()
  @HiveField(2)
  bool isEnding;
  @override
  @JsonKey()
  @HiveField(3)
  String? serialNumber;
  @override
  @JsonKey()
  @HiveField(4)
  String? location;
  @override
  @JsonKey()
  @HiveField(5)
  String? enemyInfo;
  @override
  @JsonKey()
  @HiveField(6)
  String? mainBriefing;
  @override
  @JsonKey()
  @HiveField(7)
  String? alternativeBriefing;
  @override
  @JsonKey()
  @HiveField(8)
  String? passCode;
  @override
  @JsonKey()
  @HiveField(9)
  List<int> previousTasksIDs;
  @override
  @JsonKey()
  @HiveField(10)
  List<ActionModel> actions;
  @override
  @JsonKey()
  @HiveField(11)
  List<ConditionModel> conditions;
  @override
  @JsonKey()
  @HiveField(12)
  bool allConditionsRequired;
  @override
  @JsonKey()
  @HiveField(13)
  List<UploadedFileModel> images;
  @override
  @JsonKey()
  @HiveField(14)
  bool allowPassWithoutCode;
  @override
  @JsonKey()
  @HiveField(15)
  String? formalBriefing;
  @override
  @JsonKey()
  @HiveField(16)
  List<UploadedFileModel> audios;

  @override
  String toString() {
    return 'TaskModel(id: $id, name: $name, isEnding: $isEnding, serialNumber: $serialNumber, location: $location, enemyInfo: $enemyInfo, mainBriefing: $mainBriefing, alternativeBriefing: $alternativeBriefing, passCode: $passCode, previousTasksIDs: $previousTasksIDs, actions: $actions, conditions: $conditions, allConditionsRequired: $allConditionsRequired, images: $images, allowPassWithoutCode: $allowPassWithoutCode, formalBriefing: $formalBriefing, audios: $audios)';
  }

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskModelImplCopyWith<_$TaskModelImpl> get copyWith =>
      __$$TaskModelImplCopyWithImpl<_$TaskModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskModelImplToJson(
      this,
    );
  }
}

abstract class _TaskModel implements TaskModel {
  factory _TaskModel(
      {@HiveField(0) required int id,
      @HiveField(1) String? name,
      @HiveField(2) bool isEnding,
      @HiveField(3) String? serialNumber,
      @HiveField(4) String? location,
      @HiveField(5) String? enemyInfo,
      @HiveField(6) String? mainBriefing,
      @HiveField(7) String? alternativeBriefing,
      @HiveField(8) String? passCode,
      @HiveField(9) List<int> previousTasksIDs,
      @HiveField(10) List<ActionModel> actions,
      @HiveField(11) List<ConditionModel> conditions,
      @HiveField(12) bool allConditionsRequired,
      @HiveField(13) List<UploadedFileModel> images,
      @HiveField(14) bool allowPassWithoutCode,
      @HiveField(15) String? formalBriefing,
      @HiveField(16) List<UploadedFileModel> audios}) = _$TaskModelImpl;

  factory _TaskModel.fromJson(Map<String, dynamic> json) =
      _$TaskModelImpl.fromJson;

  @override
  @HiveField(0)
  int get id;
  @HiveField(0)
  set id(int value);
  @override
  @HiveField(1)
  String? get name;
  @HiveField(1)
  set name(String? value);
  @override
  @HiveField(2)
  bool get isEnding;
  @HiveField(2)
  set isEnding(bool value);
  @override
  @HiveField(3)
  String? get serialNumber;
  @HiveField(3)
  set serialNumber(String? value);
  @override
  @HiveField(4)
  String? get location;
  @HiveField(4)
  set location(String? value);
  @override
  @HiveField(5)
  String? get enemyInfo;
  @HiveField(5)
  set enemyInfo(String? value);
  @override
  @HiveField(6)
  String? get mainBriefing;
  @HiveField(6)
  set mainBriefing(String? value);
  @override
  @HiveField(7)
  String? get alternativeBriefing;
  @HiveField(7)
  set alternativeBriefing(String? value);
  @override
  @HiveField(8)
  String? get passCode;
  @HiveField(8)
  set passCode(String? value);
  @override
  @HiveField(9)
  List<int> get previousTasksIDs;
  @HiveField(9)
  set previousTasksIDs(List<int> value);
  @override
  @HiveField(10)
  List<ActionModel> get actions;
  @HiveField(10)
  set actions(List<ActionModel> value);
  @override
  @HiveField(11)
  List<ConditionModel> get conditions;
  @HiveField(11)
  set conditions(List<ConditionModel> value);
  @override
  @HiveField(12)
  bool get allConditionsRequired;
  @HiveField(12)
  set allConditionsRequired(bool value);
  @override
  @HiveField(13)
  List<UploadedFileModel> get images;
  @HiveField(13)
  set images(List<UploadedFileModel> value);
  @override
  @HiveField(14)
  bool get allowPassWithoutCode;
  @HiveField(14)
  set allowPassWithoutCode(bool value);
  @override
  @HiveField(15)
  String? get formalBriefing;
  @HiveField(15)
  set formalBriefing(String? value);
  @override
  @HiveField(16)
  List<UploadedFileModel> get audios;
  @HiveField(16)
  set audios(List<UploadedFileModel> value);

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskModelImplCopyWith<_$TaskModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
