// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stage_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StageModel {
  String get location => throw _privateConstructorUsedError;
  List<TaskModel> get tasksForStage => throw _privateConstructorUsedError;

  /// Create a copy of StageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StageModelCopyWith<StageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StageModelCopyWith<$Res> {
  factory $StageModelCopyWith(
          StageModel value, $Res Function(StageModel) then) =
      _$StageModelCopyWithImpl<$Res, StageModel>;
  @useResult
  $Res call({String location, List<TaskModel> tasksForStage});
}

/// @nodoc
class _$StageModelCopyWithImpl<$Res, $Val extends StageModel>
    implements $StageModelCopyWith<$Res> {
  _$StageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? location = null,
    Object? tasksForStage = null,
  }) {
    return _then(_value.copyWith(
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      tasksForStage: null == tasksForStage
          ? _value.tasksForStage
          : tasksForStage // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StageModelImplCopyWith<$Res>
    implements $StageModelCopyWith<$Res> {
  factory _$$StageModelImplCopyWith(
          _$StageModelImpl value, $Res Function(_$StageModelImpl) then) =
      __$$StageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String location, List<TaskModel> tasksForStage});
}

/// @nodoc
class __$$StageModelImplCopyWithImpl<$Res>
    extends _$StageModelCopyWithImpl<$Res, _$StageModelImpl>
    implements _$$StageModelImplCopyWith<$Res> {
  __$$StageModelImplCopyWithImpl(
      _$StageModelImpl _value, $Res Function(_$StageModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of StageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? location = null,
    Object? tasksForStage = null,
  }) {
    return _then(_$StageModelImpl(
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      tasksForStage: null == tasksForStage
          ? _value._tasksForStage
          : tasksForStage // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
    ));
  }
}

/// @nodoc

class _$StageModelImpl implements _StageModel {
  const _$StageModelImpl(
      {required this.location, required final List<TaskModel> tasksForStage})
      : _tasksForStage = tasksForStage;

  @override
  final String location;
  final List<TaskModel> _tasksForStage;
  @override
  List<TaskModel> get tasksForStage {
    if (_tasksForStage is EqualUnmodifiableListView) return _tasksForStage;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tasksForStage);
  }

  @override
  String toString() {
    return 'StageModel(location: $location, tasksForStage: $tasksForStage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StageModelImpl &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality()
                .equals(other._tasksForStage, _tasksForStage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, location,
      const DeepCollectionEquality().hash(_tasksForStage));

  /// Create a copy of StageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StageModelImplCopyWith<_$StageModelImpl> get copyWith =>
      __$$StageModelImplCopyWithImpl<_$StageModelImpl>(this, _$identity);
}

abstract class _StageModel implements StageModel {
  const factory _StageModel(
      {required final String location,
      required final List<TaskModel> tasksForStage}) = _$StageModelImpl;

  @override
  String get location;
  @override
  List<TaskModel> get tasksForStage;

  /// Create a copy of StageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StageModelImplCopyWith<_$StageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
