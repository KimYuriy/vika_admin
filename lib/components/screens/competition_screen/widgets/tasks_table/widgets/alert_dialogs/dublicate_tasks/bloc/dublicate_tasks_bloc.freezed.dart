// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dublicate_tasks_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DublicateTasksEvents {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<TaskModel> tasks, List<TeamClassMin> teamClasses)
        setData,
    required TResult Function(int id, bool newValue) checkTeamClass,
    required TResult Function(String className) addNewTeamClass,
    required TResult Function(int id) deleteNewTeamClass,
    required TResult Function() resetData,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult? Function(int id, bool newValue)? checkTeamClass,
    TResult? Function(String className)? addNewTeamClass,
    TResult? Function(int id)? deleteNewTeamClass,
    TResult? Function()? resetData,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult Function(int id, bool newValue)? checkTeamClass,
    TResult Function(String className)? addNewTeamClass,
    TResult Function(int id)? deleteNewTeamClass,
    TResult Function()? resetData,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetData value) setData,
    required TResult Function(_CheckTeamClass value) checkTeamClass,
    required TResult Function(_AddNewTeamClass value) addNewTeamClass,
    required TResult Function(_DeleteNewTeamClass value) deleteNewTeamClass,
    required TResult Function(_ResetData value) resetData,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetData value)? setData,
    TResult? Function(_CheckTeamClass value)? checkTeamClass,
    TResult? Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult? Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult? Function(_ResetData value)? resetData,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetData value)? setData,
    TResult Function(_CheckTeamClass value)? checkTeamClass,
    TResult Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult Function(_ResetData value)? resetData,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DublicateTasksEventsCopyWith<$Res> {
  factory $DublicateTasksEventsCopyWith(DublicateTasksEvents value,
          $Res Function(DublicateTasksEvents) then) =
      _$DublicateTasksEventsCopyWithImpl<$Res, DublicateTasksEvents>;
}

/// @nodoc
class _$DublicateTasksEventsCopyWithImpl<$Res,
        $Val extends DublicateTasksEvents>
    implements $DublicateTasksEventsCopyWith<$Res> {
  _$DublicateTasksEventsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SetDataImplCopyWith<$Res> {
  factory _$$SetDataImplCopyWith(
          _$SetDataImpl value, $Res Function(_$SetDataImpl) then) =
      __$$SetDataImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<TaskModel> tasks, List<TeamClassMin> teamClasses});
}

/// @nodoc
class __$$SetDataImplCopyWithImpl<$Res>
    extends _$DublicateTasksEventsCopyWithImpl<$Res, _$SetDataImpl>
    implements _$$SetDataImplCopyWith<$Res> {
  __$$SetDataImplCopyWithImpl(
      _$SetDataImpl _value, $Res Function(_$SetDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tasks = null,
    Object? teamClasses = null,
  }) {
    return _then(_$SetDataImpl(
      tasks: null == tasks
          ? _value._tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
      teamClasses: null == teamClasses
          ? _value._teamClasses
          : teamClasses // ignore: cast_nullable_to_non_nullable
              as List<TeamClassMin>,
    ));
  }
}

/// @nodoc

class _$SetDataImpl implements _SetData {
  const _$SetDataImpl(
      {required final List<TaskModel> tasks,
      required final List<TeamClassMin> teamClasses})
      : _tasks = tasks,
        _teamClasses = teamClasses;

  final List<TaskModel> _tasks;
  @override
  List<TaskModel> get tasks {
    if (_tasks is EqualUnmodifiableListView) return _tasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tasks);
  }

  final List<TeamClassMin> _teamClasses;
  @override
  List<TeamClassMin> get teamClasses {
    if (_teamClasses is EqualUnmodifiableListView) return _teamClasses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_teamClasses);
  }

  @override
  String toString() {
    return 'DublicateTasksEvents.setData(tasks: $tasks, teamClasses: $teamClasses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetDataImpl &&
            const DeepCollectionEquality().equals(other._tasks, _tasks) &&
            const DeepCollectionEquality()
                .equals(other._teamClasses, _teamClasses));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_tasks),
      const DeepCollectionEquality().hash(_teamClasses));

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetDataImplCopyWith<_$SetDataImpl> get copyWith =>
      __$$SetDataImplCopyWithImpl<_$SetDataImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<TaskModel> tasks, List<TeamClassMin> teamClasses)
        setData,
    required TResult Function(int id, bool newValue) checkTeamClass,
    required TResult Function(String className) addNewTeamClass,
    required TResult Function(int id) deleteNewTeamClass,
    required TResult Function() resetData,
  }) {
    return setData(tasks, teamClasses);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult? Function(int id, bool newValue)? checkTeamClass,
    TResult? Function(String className)? addNewTeamClass,
    TResult? Function(int id)? deleteNewTeamClass,
    TResult? Function()? resetData,
  }) {
    return setData?.call(tasks, teamClasses);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult Function(int id, bool newValue)? checkTeamClass,
    TResult Function(String className)? addNewTeamClass,
    TResult Function(int id)? deleteNewTeamClass,
    TResult Function()? resetData,
    required TResult orElse(),
  }) {
    if (setData != null) {
      return setData(tasks, teamClasses);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetData value) setData,
    required TResult Function(_CheckTeamClass value) checkTeamClass,
    required TResult Function(_AddNewTeamClass value) addNewTeamClass,
    required TResult Function(_DeleteNewTeamClass value) deleteNewTeamClass,
    required TResult Function(_ResetData value) resetData,
  }) {
    return setData(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetData value)? setData,
    TResult? Function(_CheckTeamClass value)? checkTeamClass,
    TResult? Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult? Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult? Function(_ResetData value)? resetData,
  }) {
    return setData?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetData value)? setData,
    TResult Function(_CheckTeamClass value)? checkTeamClass,
    TResult Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult Function(_ResetData value)? resetData,
    required TResult orElse(),
  }) {
    if (setData != null) {
      return setData(this);
    }
    return orElse();
  }
}

abstract class _SetData implements DublicateTasksEvents {
  const factory _SetData(
      {required final List<TaskModel> tasks,
      required final List<TeamClassMin> teamClasses}) = _$SetDataImpl;

  List<TaskModel> get tasks;
  List<TeamClassMin> get teamClasses;

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetDataImplCopyWith<_$SetDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CheckTeamClassImplCopyWith<$Res> {
  factory _$$CheckTeamClassImplCopyWith(_$CheckTeamClassImpl value,
          $Res Function(_$CheckTeamClassImpl) then) =
      __$$CheckTeamClassImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id, bool newValue});
}

/// @nodoc
class __$$CheckTeamClassImplCopyWithImpl<$Res>
    extends _$DublicateTasksEventsCopyWithImpl<$Res, _$CheckTeamClassImpl>
    implements _$$CheckTeamClassImplCopyWith<$Res> {
  __$$CheckTeamClassImplCopyWithImpl(
      _$CheckTeamClassImpl _value, $Res Function(_$CheckTeamClassImpl) _then)
      : super(_value, _then);

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? newValue = null,
  }) {
    return _then(_$CheckTeamClassImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      newValue: null == newValue
          ? _value.newValue
          : newValue // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$CheckTeamClassImpl implements _CheckTeamClass {
  const _$CheckTeamClassImpl({required this.id, required this.newValue});

  @override
  final int id;
  @override
  final bool newValue;

  @override
  String toString() {
    return 'DublicateTasksEvents.checkTeamClass(id: $id, newValue: $newValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckTeamClassImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.newValue, newValue) ||
                other.newValue == newValue));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, newValue);

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckTeamClassImplCopyWith<_$CheckTeamClassImpl> get copyWith =>
      __$$CheckTeamClassImplCopyWithImpl<_$CheckTeamClassImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<TaskModel> tasks, List<TeamClassMin> teamClasses)
        setData,
    required TResult Function(int id, bool newValue) checkTeamClass,
    required TResult Function(String className) addNewTeamClass,
    required TResult Function(int id) deleteNewTeamClass,
    required TResult Function() resetData,
  }) {
    return checkTeamClass(id, newValue);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult? Function(int id, bool newValue)? checkTeamClass,
    TResult? Function(String className)? addNewTeamClass,
    TResult? Function(int id)? deleteNewTeamClass,
    TResult? Function()? resetData,
  }) {
    return checkTeamClass?.call(id, newValue);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult Function(int id, bool newValue)? checkTeamClass,
    TResult Function(String className)? addNewTeamClass,
    TResult Function(int id)? deleteNewTeamClass,
    TResult Function()? resetData,
    required TResult orElse(),
  }) {
    if (checkTeamClass != null) {
      return checkTeamClass(id, newValue);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetData value) setData,
    required TResult Function(_CheckTeamClass value) checkTeamClass,
    required TResult Function(_AddNewTeamClass value) addNewTeamClass,
    required TResult Function(_DeleteNewTeamClass value) deleteNewTeamClass,
    required TResult Function(_ResetData value) resetData,
  }) {
    return checkTeamClass(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetData value)? setData,
    TResult? Function(_CheckTeamClass value)? checkTeamClass,
    TResult? Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult? Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult? Function(_ResetData value)? resetData,
  }) {
    return checkTeamClass?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetData value)? setData,
    TResult Function(_CheckTeamClass value)? checkTeamClass,
    TResult Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult Function(_ResetData value)? resetData,
    required TResult orElse(),
  }) {
    if (checkTeamClass != null) {
      return checkTeamClass(this);
    }
    return orElse();
  }
}

abstract class _CheckTeamClass implements DublicateTasksEvents {
  const factory _CheckTeamClass(
      {required final int id,
      required final bool newValue}) = _$CheckTeamClassImpl;

  int get id;
  bool get newValue;

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckTeamClassImplCopyWith<_$CheckTeamClassImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddNewTeamClassImplCopyWith<$Res> {
  factory _$$AddNewTeamClassImplCopyWith(_$AddNewTeamClassImpl value,
          $Res Function(_$AddNewTeamClassImpl) then) =
      __$$AddNewTeamClassImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String className});
}

/// @nodoc
class __$$AddNewTeamClassImplCopyWithImpl<$Res>
    extends _$DublicateTasksEventsCopyWithImpl<$Res, _$AddNewTeamClassImpl>
    implements _$$AddNewTeamClassImplCopyWith<$Res> {
  __$$AddNewTeamClassImplCopyWithImpl(
      _$AddNewTeamClassImpl _value, $Res Function(_$AddNewTeamClassImpl) _then)
      : super(_value, _then);

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? className = null,
  }) {
    return _then(_$AddNewTeamClassImpl(
      className: null == className
          ? _value.className
          : className // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$AddNewTeamClassImpl implements _AddNewTeamClass {
  const _$AddNewTeamClassImpl({required this.className});

  @override
  final String className;

  @override
  String toString() {
    return 'DublicateTasksEvents.addNewTeamClass(className: $className)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddNewTeamClassImpl &&
            (identical(other.className, className) ||
                other.className == className));
  }

  @override
  int get hashCode => Object.hash(runtimeType, className);

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddNewTeamClassImplCopyWith<_$AddNewTeamClassImpl> get copyWith =>
      __$$AddNewTeamClassImplCopyWithImpl<_$AddNewTeamClassImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<TaskModel> tasks, List<TeamClassMin> teamClasses)
        setData,
    required TResult Function(int id, bool newValue) checkTeamClass,
    required TResult Function(String className) addNewTeamClass,
    required TResult Function(int id) deleteNewTeamClass,
    required TResult Function() resetData,
  }) {
    return addNewTeamClass(className);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult? Function(int id, bool newValue)? checkTeamClass,
    TResult? Function(String className)? addNewTeamClass,
    TResult? Function(int id)? deleteNewTeamClass,
    TResult? Function()? resetData,
  }) {
    return addNewTeamClass?.call(className);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult Function(int id, bool newValue)? checkTeamClass,
    TResult Function(String className)? addNewTeamClass,
    TResult Function(int id)? deleteNewTeamClass,
    TResult Function()? resetData,
    required TResult orElse(),
  }) {
    if (addNewTeamClass != null) {
      return addNewTeamClass(className);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetData value) setData,
    required TResult Function(_CheckTeamClass value) checkTeamClass,
    required TResult Function(_AddNewTeamClass value) addNewTeamClass,
    required TResult Function(_DeleteNewTeamClass value) deleteNewTeamClass,
    required TResult Function(_ResetData value) resetData,
  }) {
    return addNewTeamClass(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetData value)? setData,
    TResult? Function(_CheckTeamClass value)? checkTeamClass,
    TResult? Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult? Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult? Function(_ResetData value)? resetData,
  }) {
    return addNewTeamClass?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetData value)? setData,
    TResult Function(_CheckTeamClass value)? checkTeamClass,
    TResult Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult Function(_ResetData value)? resetData,
    required TResult orElse(),
  }) {
    if (addNewTeamClass != null) {
      return addNewTeamClass(this);
    }
    return orElse();
  }
}

abstract class _AddNewTeamClass implements DublicateTasksEvents {
  const factory _AddNewTeamClass({required final String className}) =
      _$AddNewTeamClassImpl;

  String get className;

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddNewTeamClassImplCopyWith<_$AddNewTeamClassImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteNewTeamClassImplCopyWith<$Res> {
  factory _$$DeleteNewTeamClassImplCopyWith(_$DeleteNewTeamClassImpl value,
          $Res Function(_$DeleteNewTeamClassImpl) then) =
      __$$DeleteNewTeamClassImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$DeleteNewTeamClassImplCopyWithImpl<$Res>
    extends _$DublicateTasksEventsCopyWithImpl<$Res, _$DeleteNewTeamClassImpl>
    implements _$$DeleteNewTeamClassImplCopyWith<$Res> {
  __$$DeleteNewTeamClassImplCopyWithImpl(_$DeleteNewTeamClassImpl _value,
      $Res Function(_$DeleteNewTeamClassImpl) _then)
      : super(_value, _then);

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$DeleteNewTeamClassImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$DeleteNewTeamClassImpl implements _DeleteNewTeamClass {
  const _$DeleteNewTeamClassImpl({required this.id});

  @override
  final int id;

  @override
  String toString() {
    return 'DublicateTasksEvents.deleteNewTeamClass(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteNewTeamClassImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteNewTeamClassImplCopyWith<_$DeleteNewTeamClassImpl> get copyWith =>
      __$$DeleteNewTeamClassImplCopyWithImpl<_$DeleteNewTeamClassImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<TaskModel> tasks, List<TeamClassMin> teamClasses)
        setData,
    required TResult Function(int id, bool newValue) checkTeamClass,
    required TResult Function(String className) addNewTeamClass,
    required TResult Function(int id) deleteNewTeamClass,
    required TResult Function() resetData,
  }) {
    return deleteNewTeamClass(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult? Function(int id, bool newValue)? checkTeamClass,
    TResult? Function(String className)? addNewTeamClass,
    TResult? Function(int id)? deleteNewTeamClass,
    TResult? Function()? resetData,
  }) {
    return deleteNewTeamClass?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult Function(int id, bool newValue)? checkTeamClass,
    TResult Function(String className)? addNewTeamClass,
    TResult Function(int id)? deleteNewTeamClass,
    TResult Function()? resetData,
    required TResult orElse(),
  }) {
    if (deleteNewTeamClass != null) {
      return deleteNewTeamClass(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetData value) setData,
    required TResult Function(_CheckTeamClass value) checkTeamClass,
    required TResult Function(_AddNewTeamClass value) addNewTeamClass,
    required TResult Function(_DeleteNewTeamClass value) deleteNewTeamClass,
    required TResult Function(_ResetData value) resetData,
  }) {
    return deleteNewTeamClass(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetData value)? setData,
    TResult? Function(_CheckTeamClass value)? checkTeamClass,
    TResult? Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult? Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult? Function(_ResetData value)? resetData,
  }) {
    return deleteNewTeamClass?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetData value)? setData,
    TResult Function(_CheckTeamClass value)? checkTeamClass,
    TResult Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult Function(_ResetData value)? resetData,
    required TResult orElse(),
  }) {
    if (deleteNewTeamClass != null) {
      return deleteNewTeamClass(this);
    }
    return orElse();
  }
}

abstract class _DeleteNewTeamClass implements DublicateTasksEvents {
  const factory _DeleteNewTeamClass({required final int id}) =
      _$DeleteNewTeamClassImpl;

  int get id;

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeleteNewTeamClassImplCopyWith<_$DeleteNewTeamClassImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResetDataImplCopyWith<$Res> {
  factory _$$ResetDataImplCopyWith(
          _$ResetDataImpl value, $Res Function(_$ResetDataImpl) then) =
      __$$ResetDataImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetDataImplCopyWithImpl<$Res>
    extends _$DublicateTasksEventsCopyWithImpl<$Res, _$ResetDataImpl>
    implements _$$ResetDataImplCopyWith<$Res> {
  __$$ResetDataImplCopyWithImpl(
      _$ResetDataImpl _value, $Res Function(_$ResetDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of DublicateTasksEvents
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetDataImpl implements _ResetData {
  const _$ResetDataImpl();

  @override
  String toString() {
    return 'DublicateTasksEvents.resetData()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResetDataImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<TaskModel> tasks, List<TeamClassMin> teamClasses)
        setData,
    required TResult Function(int id, bool newValue) checkTeamClass,
    required TResult Function(String className) addNewTeamClass,
    required TResult Function(int id) deleteNewTeamClass,
    required TResult Function() resetData,
  }) {
    return resetData();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult? Function(int id, bool newValue)? checkTeamClass,
    TResult? Function(String className)? addNewTeamClass,
    TResult? Function(int id)? deleteNewTeamClass,
    TResult? Function()? resetData,
  }) {
    return resetData?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses)?
        setData,
    TResult Function(int id, bool newValue)? checkTeamClass,
    TResult Function(String className)? addNewTeamClass,
    TResult Function(int id)? deleteNewTeamClass,
    TResult Function()? resetData,
    required TResult orElse(),
  }) {
    if (resetData != null) {
      return resetData();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetData value) setData,
    required TResult Function(_CheckTeamClass value) checkTeamClass,
    required TResult Function(_AddNewTeamClass value) addNewTeamClass,
    required TResult Function(_DeleteNewTeamClass value) deleteNewTeamClass,
    required TResult Function(_ResetData value) resetData,
  }) {
    return resetData(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetData value)? setData,
    TResult? Function(_CheckTeamClass value)? checkTeamClass,
    TResult? Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult? Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult? Function(_ResetData value)? resetData,
  }) {
    return resetData?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetData value)? setData,
    TResult Function(_CheckTeamClass value)? checkTeamClass,
    TResult Function(_AddNewTeamClass value)? addNewTeamClass,
    TResult Function(_DeleteNewTeamClass value)? deleteNewTeamClass,
    TResult Function(_ResetData value)? resetData,
    required TResult orElse(),
  }) {
    if (resetData != null) {
      return resetData(this);
    }
    return orElse();
  }
}

abstract class _ResetData implements DublicateTasksEvents {
  const factory _ResetData() = _$ResetDataImpl;
}

/// @nodoc
mixin _$DublicateTasksStates {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<TaskModel> tasks,
            List<TeamClassMin> teamClasses, List<TeamClassMin> newTeamClasses)
        dataUpdated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses,
            List<TeamClassMin> newTeamClasses)?
        dataUpdated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses,
            List<TeamClassMin> newTeamClasses)?
        dataUpdated,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_DataUpdated value) dataUpdated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_DataUpdated value)? dataUpdated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_DataUpdated value)? dataUpdated,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DublicateTasksStatesCopyWith<$Res> {
  factory $DublicateTasksStatesCopyWith(DublicateTasksStates value,
          $Res Function(DublicateTasksStates) then) =
      _$DublicateTasksStatesCopyWithImpl<$Res, DublicateTasksStates>;
}

/// @nodoc
class _$DublicateTasksStatesCopyWithImpl<$Res,
        $Val extends DublicateTasksStates>
    implements $DublicateTasksStatesCopyWith<$Res> {
  _$DublicateTasksStatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DublicateTasksStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$DublicateTasksStatesCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of DublicateTasksStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'DublicateTasksStates.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<TaskModel> tasks,
            List<TeamClassMin> teamClasses, List<TeamClassMin> newTeamClasses)
        dataUpdated,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses,
            List<TeamClassMin> newTeamClasses)?
        dataUpdated,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses,
            List<TeamClassMin> newTeamClasses)?
        dataUpdated,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_DataUpdated value) dataUpdated,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_DataUpdated value)? dataUpdated,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_DataUpdated value)? dataUpdated,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements DublicateTasksStates {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$DataUpdatedImplCopyWith<$Res> {
  factory _$$DataUpdatedImplCopyWith(
          _$DataUpdatedImpl value, $Res Function(_$DataUpdatedImpl) then) =
      __$$DataUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<TaskModel> tasks,
      List<TeamClassMin> teamClasses,
      List<TeamClassMin> newTeamClasses});
}

/// @nodoc
class __$$DataUpdatedImplCopyWithImpl<$Res>
    extends _$DublicateTasksStatesCopyWithImpl<$Res, _$DataUpdatedImpl>
    implements _$$DataUpdatedImplCopyWith<$Res> {
  __$$DataUpdatedImplCopyWithImpl(
      _$DataUpdatedImpl _value, $Res Function(_$DataUpdatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of DublicateTasksStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tasks = null,
    Object? teamClasses = null,
    Object? newTeamClasses = null,
  }) {
    return _then(_$DataUpdatedImpl(
      tasks: null == tasks
          ? _value._tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
      teamClasses: null == teamClasses
          ? _value._teamClasses
          : teamClasses // ignore: cast_nullable_to_non_nullable
              as List<TeamClassMin>,
      newTeamClasses: null == newTeamClasses
          ? _value._newTeamClasses
          : newTeamClasses // ignore: cast_nullable_to_non_nullable
              as List<TeamClassMin>,
    ));
  }
}

/// @nodoc

class _$DataUpdatedImpl implements _DataUpdated {
  const _$DataUpdatedImpl(
      {required final List<TaskModel> tasks,
      required final List<TeamClassMin> teamClasses,
      final List<TeamClassMin> newTeamClasses = const []})
      : _tasks = tasks,
        _teamClasses = teamClasses,
        _newTeamClasses = newTeamClasses;

  final List<TaskModel> _tasks;
  @override
  List<TaskModel> get tasks {
    if (_tasks is EqualUnmodifiableListView) return _tasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tasks);
  }

  final List<TeamClassMin> _teamClasses;
  @override
  List<TeamClassMin> get teamClasses {
    if (_teamClasses is EqualUnmodifiableListView) return _teamClasses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_teamClasses);
  }

  final List<TeamClassMin> _newTeamClasses;
  @override
  @JsonKey()
  List<TeamClassMin> get newTeamClasses {
    if (_newTeamClasses is EqualUnmodifiableListView) return _newTeamClasses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_newTeamClasses);
  }

  @override
  String toString() {
    return 'DublicateTasksStates.dataUpdated(tasks: $tasks, teamClasses: $teamClasses, newTeamClasses: $newTeamClasses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataUpdatedImpl &&
            const DeepCollectionEquality().equals(other._tasks, _tasks) &&
            const DeepCollectionEquality()
                .equals(other._teamClasses, _teamClasses) &&
            const DeepCollectionEquality()
                .equals(other._newTeamClasses, _newTeamClasses));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_tasks),
      const DeepCollectionEquality().hash(_teamClasses),
      const DeepCollectionEquality().hash(_newTeamClasses));

  /// Create a copy of DublicateTasksStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataUpdatedImplCopyWith<_$DataUpdatedImpl> get copyWith =>
      __$$DataUpdatedImplCopyWithImpl<_$DataUpdatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<TaskModel> tasks,
            List<TeamClassMin> teamClasses, List<TeamClassMin> newTeamClasses)
        dataUpdated,
  }) {
    return dataUpdated(tasks, teamClasses, newTeamClasses);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses,
            List<TeamClassMin> newTeamClasses)?
        dataUpdated,
  }) {
    return dataUpdated?.call(tasks, teamClasses, newTeamClasses);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<TaskModel> tasks, List<TeamClassMin> teamClasses,
            List<TeamClassMin> newTeamClasses)?
        dataUpdated,
    required TResult orElse(),
  }) {
    if (dataUpdated != null) {
      return dataUpdated(tasks, teamClasses, newTeamClasses);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_DataUpdated value) dataUpdated,
  }) {
    return dataUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_DataUpdated value)? dataUpdated,
  }) {
    return dataUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_DataUpdated value)? dataUpdated,
    required TResult orElse(),
  }) {
    if (dataUpdated != null) {
      return dataUpdated(this);
    }
    return orElse();
  }
}

abstract class _DataUpdated implements DublicateTasksStates {
  const factory _DataUpdated(
      {required final List<TaskModel> tasks,
      required final List<TeamClassMin> teamClasses,
      final List<TeamClassMin> newTeamClasses}) = _$DataUpdatedImpl;

  List<TaskModel> get tasks;
  List<TeamClassMin> get teamClasses;
  List<TeamClassMin> get newTeamClasses;

  /// Create a copy of DublicateTasksStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataUpdatedImplCopyWith<_$DataUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
