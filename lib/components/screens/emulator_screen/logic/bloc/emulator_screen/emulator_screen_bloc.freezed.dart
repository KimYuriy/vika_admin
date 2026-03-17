// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'emulator_screen_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EmulatorScreenEvents {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<TaskModel> tasks) setCompetition,
    required TResult Function(TaskModel newTask) loadTask,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        finishCurrentTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks)? setCompetition,
    TResult? Function(TaskModel newTask)? loadTask,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        finishCurrentTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks)? setCompetition,
    TResult Function(TaskModel newTask)? loadTask,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        finishCurrentTask,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetCompetition value) setCompetition,
    required TResult Function(_LoadTask value) loadTask,
    required TResult Function(_FinishCurrentTask value) finishCurrentTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetCompetition value)? setCompetition,
    TResult? Function(_LoadTask value)? loadTask,
    TResult? Function(_FinishCurrentTask value)? finishCurrentTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetCompetition value)? setCompetition,
    TResult Function(_LoadTask value)? loadTask,
    TResult Function(_FinishCurrentTask value)? finishCurrentTask,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmulatorScreenEventsCopyWith<$Res> {
  factory $EmulatorScreenEventsCopyWith(EmulatorScreenEvents value,
          $Res Function(EmulatorScreenEvents) then) =
      _$EmulatorScreenEventsCopyWithImpl<$Res, EmulatorScreenEvents>;
}

/// @nodoc
class _$EmulatorScreenEventsCopyWithImpl<$Res,
        $Val extends EmulatorScreenEvents>
    implements $EmulatorScreenEventsCopyWith<$Res> {
  _$EmulatorScreenEventsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SetCompetitionImplCopyWith<$Res> {
  factory _$$SetCompetitionImplCopyWith(_$SetCompetitionImpl value,
          $Res Function(_$SetCompetitionImpl) then) =
      __$$SetCompetitionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<TaskModel> tasks});
}

/// @nodoc
class __$$SetCompetitionImplCopyWithImpl<$Res>
    extends _$EmulatorScreenEventsCopyWithImpl<$Res, _$SetCompetitionImpl>
    implements _$$SetCompetitionImplCopyWith<$Res> {
  __$$SetCompetitionImplCopyWithImpl(
      _$SetCompetitionImpl _value, $Res Function(_$SetCompetitionImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tasks = null,
  }) {
    return _then(_$SetCompetitionImpl(
      tasks: null == tasks
          ? _value._tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as List<TaskModel>,
    ));
  }
}

/// @nodoc

class _$SetCompetitionImpl implements _SetCompetition {
  const _$SetCompetitionImpl({required final List<TaskModel> tasks})
      : _tasks = tasks;

  final List<TaskModel> _tasks;
  @override
  List<TaskModel> get tasks {
    if (_tasks is EqualUnmodifiableListView) return _tasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tasks);
  }

  @override
  String toString() {
    return 'EmulatorScreenEvents.setCompetition(tasks: $tasks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetCompetitionImpl &&
            const DeepCollectionEquality().equals(other._tasks, _tasks));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_tasks));

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetCompetitionImplCopyWith<_$SetCompetitionImpl> get copyWith =>
      __$$SetCompetitionImplCopyWithImpl<_$SetCompetitionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<TaskModel> tasks) setCompetition,
    required TResult Function(TaskModel newTask) loadTask,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        finishCurrentTask,
  }) {
    return setCompetition(tasks);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks)? setCompetition,
    TResult? Function(TaskModel newTask)? loadTask,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        finishCurrentTask,
  }) {
    return setCompetition?.call(tasks);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks)? setCompetition,
    TResult Function(TaskModel newTask)? loadTask,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        finishCurrentTask,
    required TResult orElse(),
  }) {
    if (setCompetition != null) {
      return setCompetition(tasks);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetCompetition value) setCompetition,
    required TResult Function(_LoadTask value) loadTask,
    required TResult Function(_FinishCurrentTask value) finishCurrentTask,
  }) {
    return setCompetition(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetCompetition value)? setCompetition,
    TResult? Function(_LoadTask value)? loadTask,
    TResult? Function(_FinishCurrentTask value)? finishCurrentTask,
  }) {
    return setCompetition?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetCompetition value)? setCompetition,
    TResult Function(_LoadTask value)? loadTask,
    TResult Function(_FinishCurrentTask value)? finishCurrentTask,
    required TResult orElse(),
  }) {
    if (setCompetition != null) {
      return setCompetition(this);
    }
    return orElse();
  }
}

abstract class _SetCompetition implements EmulatorScreenEvents {
  const factory _SetCompetition({required final List<TaskModel> tasks}) =
      _$SetCompetitionImpl;

  List<TaskModel> get tasks;

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetCompetitionImplCopyWith<_$SetCompetitionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadTaskImplCopyWith<$Res> {
  factory _$$LoadTaskImplCopyWith(
          _$LoadTaskImpl value, $Res Function(_$LoadTaskImpl) then) =
      __$$LoadTaskImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TaskModel newTask});

  $TaskModelCopyWith<$Res> get newTask;
}

/// @nodoc
class __$$LoadTaskImplCopyWithImpl<$Res>
    extends _$EmulatorScreenEventsCopyWithImpl<$Res, _$LoadTaskImpl>
    implements _$$LoadTaskImplCopyWith<$Res> {
  __$$LoadTaskImplCopyWithImpl(
      _$LoadTaskImpl _value, $Res Function(_$LoadTaskImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? newTask = null,
  }) {
    return _then(_$LoadTaskImpl(
      newTask: null == newTask
          ? _value.newTask
          : newTask // ignore: cast_nullable_to_non_nullable
              as TaskModel,
    ));
  }

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskModelCopyWith<$Res> get newTask {
    return $TaskModelCopyWith<$Res>(_value.newTask, (value) {
      return _then(_value.copyWith(newTask: value));
    });
  }
}

/// @nodoc

class _$LoadTaskImpl implements _LoadTask {
  const _$LoadTaskImpl({required this.newTask});

  @override
  final TaskModel newTask;

  @override
  String toString() {
    return 'EmulatorScreenEvents.loadTask(newTask: $newTask)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadTaskImpl &&
            (identical(other.newTask, newTask) || other.newTask == newTask));
  }

  @override
  int get hashCode => Object.hash(runtimeType, newTask);

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadTaskImplCopyWith<_$LoadTaskImpl> get copyWith =>
      __$$LoadTaskImplCopyWithImpl<_$LoadTaskImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<TaskModel> tasks) setCompetition,
    required TResult Function(TaskModel newTask) loadTask,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        finishCurrentTask,
  }) {
    return loadTask(newTask);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks)? setCompetition,
    TResult? Function(TaskModel newTask)? loadTask,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        finishCurrentTask,
  }) {
    return loadTask?.call(newTask);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks)? setCompetition,
    TResult Function(TaskModel newTask)? loadTask,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        finishCurrentTask,
    required TResult orElse(),
  }) {
    if (loadTask != null) {
      return loadTask(newTask);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetCompetition value) setCompetition,
    required TResult Function(_LoadTask value) loadTask,
    required TResult Function(_FinishCurrentTask value) finishCurrentTask,
  }) {
    return loadTask(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetCompetition value)? setCompetition,
    TResult? Function(_LoadTask value)? loadTask,
    TResult? Function(_FinishCurrentTask value)? finishCurrentTask,
  }) {
    return loadTask?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetCompetition value)? setCompetition,
    TResult Function(_LoadTask value)? loadTask,
    TResult Function(_FinishCurrentTask value)? finishCurrentTask,
    required TResult orElse(),
  }) {
    if (loadTask != null) {
      return loadTask(this);
    }
    return orElse();
  }
}

abstract class _LoadTask implements EmulatorScreenEvents {
  const factory _LoadTask({required final TaskModel newTask}) = _$LoadTaskImpl;

  TaskModel get newTask;

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadTaskImplCopyWith<_$LoadTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FinishCurrentTaskImplCopyWith<$Res> {
  factory _$$FinishCurrentTaskImplCopyWith(_$FinishCurrentTaskImpl value,
          $Res Function(_$FinishCurrentTaskImpl) then) =
      __$$FinishCurrentTaskImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TaskModel currentTask, List<ConditionModel> passedActions});

  $TaskModelCopyWith<$Res> get currentTask;
}

/// @nodoc
class __$$FinishCurrentTaskImplCopyWithImpl<$Res>
    extends _$EmulatorScreenEventsCopyWithImpl<$Res, _$FinishCurrentTaskImpl>
    implements _$$FinishCurrentTaskImplCopyWith<$Res> {
  __$$FinishCurrentTaskImplCopyWithImpl(_$FinishCurrentTaskImpl _value,
      $Res Function(_$FinishCurrentTaskImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentTask = null,
    Object? passedActions = null,
  }) {
    return _then(_$FinishCurrentTaskImpl(
      currentTask: null == currentTask
          ? _value.currentTask
          : currentTask // ignore: cast_nullable_to_non_nullable
              as TaskModel,
      passedActions: null == passedActions
          ? _value._passedActions
          : passedActions // ignore: cast_nullable_to_non_nullable
              as List<ConditionModel>,
    ));
  }

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskModelCopyWith<$Res> get currentTask {
    return $TaskModelCopyWith<$Res>(_value.currentTask, (value) {
      return _then(_value.copyWith(currentTask: value));
    });
  }
}

/// @nodoc

class _$FinishCurrentTaskImpl implements _FinishCurrentTask {
  const _$FinishCurrentTaskImpl(
      {required this.currentTask,
      required final List<ConditionModel> passedActions})
      : _passedActions = passedActions;

  @override
  final TaskModel currentTask;
  final List<ConditionModel> _passedActions;
  @override
  List<ConditionModel> get passedActions {
    if (_passedActions is EqualUnmodifiableListView) return _passedActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_passedActions);
  }

  @override
  String toString() {
    return 'EmulatorScreenEvents.finishCurrentTask(currentTask: $currentTask, passedActions: $passedActions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinishCurrentTaskImpl &&
            (identical(other.currentTask, currentTask) ||
                other.currentTask == currentTask) &&
            const DeepCollectionEquality()
                .equals(other._passedActions, _passedActions));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentTask,
      const DeepCollectionEquality().hash(_passedActions));

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinishCurrentTaskImplCopyWith<_$FinishCurrentTaskImpl> get copyWith =>
      __$$FinishCurrentTaskImplCopyWithImpl<_$FinishCurrentTaskImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<TaskModel> tasks) setCompetition,
    required TResult Function(TaskModel newTask) loadTask,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        finishCurrentTask,
  }) {
    return finishCurrentTask(currentTask, passedActions);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<TaskModel> tasks)? setCompetition,
    TResult? Function(TaskModel newTask)? loadTask,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        finishCurrentTask,
  }) {
    return finishCurrentTask?.call(currentTask, passedActions);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<TaskModel> tasks)? setCompetition,
    TResult Function(TaskModel newTask)? loadTask,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        finishCurrentTask,
    required TResult orElse(),
  }) {
    if (finishCurrentTask != null) {
      return finishCurrentTask(currentTask, passedActions);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetCompetition value) setCompetition,
    required TResult Function(_LoadTask value) loadTask,
    required TResult Function(_FinishCurrentTask value) finishCurrentTask,
  }) {
    return finishCurrentTask(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetCompetition value)? setCompetition,
    TResult? Function(_LoadTask value)? loadTask,
    TResult? Function(_FinishCurrentTask value)? finishCurrentTask,
  }) {
    return finishCurrentTask?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetCompetition value)? setCompetition,
    TResult Function(_LoadTask value)? loadTask,
    TResult Function(_FinishCurrentTask value)? finishCurrentTask,
    required TResult orElse(),
  }) {
    if (finishCurrentTask != null) {
      return finishCurrentTask(this);
    }
    return orElse();
  }
}

abstract class _FinishCurrentTask implements EmulatorScreenEvents {
  const factory _FinishCurrentTask(
          {required final TaskModel currentTask,
          required final List<ConditionModel> passedActions}) =
      _$FinishCurrentTaskImpl;

  TaskModel get currentTask;
  List<ConditionModel> get passedActions;

  /// Create a copy of EmulatorScreenEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinishCurrentTaskImplCopyWith<_$FinishCurrentTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EmulatorScreenStates {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(TaskModel task) loaded,
    required TResult Function(TaskModel task) errorLoading,
    required TResult Function() searchingNext,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(TaskModel task)? loaded,
    TResult? Function(TaskModel task)? errorLoading,
    TResult? Function()? searchingNext,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(TaskModel task)? loaded,
    TResult Function(TaskModel task)? errorLoading,
    TResult Function()? searchingNext,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_ErrorLoading value) errorLoading,
    required TResult Function(_SearchingNext value) searchingNext,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_ErrorLoading value)? errorLoading,
    TResult? Function(_SearchingNext value)? searchingNext,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_ErrorLoading value)? errorLoading,
    TResult Function(_SearchingNext value)? searchingNext,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmulatorScreenStatesCopyWith<$Res> {
  factory $EmulatorScreenStatesCopyWith(EmulatorScreenStates value,
          $Res Function(EmulatorScreenStates) then) =
      _$EmulatorScreenStatesCopyWithImpl<$Res, EmulatorScreenStates>;
}

/// @nodoc
class _$EmulatorScreenStatesCopyWithImpl<$Res,
        $Val extends EmulatorScreenStates>
    implements $EmulatorScreenStatesCopyWith<$Res> {
  _$EmulatorScreenStatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmulatorScreenStates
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
    extends _$EmulatorScreenStatesCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'EmulatorScreenStates.loading()';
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
    required TResult Function(TaskModel task) loaded,
    required TResult Function(TaskModel task) errorLoading,
    required TResult Function() searchingNext,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(TaskModel task)? loaded,
    TResult? Function(TaskModel task)? errorLoading,
    TResult? Function()? searchingNext,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(TaskModel task)? loaded,
    TResult Function(TaskModel task)? errorLoading,
    TResult Function()? searchingNext,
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
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_ErrorLoading value) errorLoading,
    required TResult Function(_SearchingNext value) searchingNext,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_ErrorLoading value)? errorLoading,
    TResult? Function(_SearchingNext value)? searchingNext,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_ErrorLoading value)? errorLoading,
    TResult Function(_SearchingNext value)? searchingNext,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements EmulatorScreenStates {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
          _$LoadedImpl value, $Res Function(_$LoadedImpl) then) =
      __$$LoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TaskModel task});

  $TaskModelCopyWith<$Res> get task;
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$EmulatorScreenStatesCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
      _$LoadedImpl _value, $Res Function(_$LoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
  }) {
    return _then(_$LoadedImpl(
      task: null == task
          ? _value.task
          : task // ignore: cast_nullable_to_non_nullable
              as TaskModel,
    ));
  }

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskModelCopyWith<$Res> get task {
    return $TaskModelCopyWith<$Res>(_value.task, (value) {
      return _then(_value.copyWith(task: value));
    });
  }
}

/// @nodoc

class _$LoadedImpl implements _Loaded {
  const _$LoadedImpl({required this.task});

  @override
  final TaskModel task;

  @override
  String toString() {
    return 'EmulatorScreenStates.loaded(task: $task)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            (identical(other.task, task) || other.task == task));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task);

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(TaskModel task) loaded,
    required TResult Function(TaskModel task) errorLoading,
    required TResult Function() searchingNext,
  }) {
    return loaded(task);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(TaskModel task)? loaded,
    TResult? Function(TaskModel task)? errorLoading,
    TResult? Function()? searchingNext,
  }) {
    return loaded?.call(task);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(TaskModel task)? loaded,
    TResult Function(TaskModel task)? errorLoading,
    TResult Function()? searchingNext,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(task);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_ErrorLoading value) errorLoading,
    required TResult Function(_SearchingNext value) searchingNext,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_ErrorLoading value)? errorLoading,
    TResult? Function(_SearchingNext value)? searchingNext,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_ErrorLoading value)? errorLoading,
    TResult Function(_SearchingNext value)? searchingNext,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class _Loaded implements EmulatorScreenStates {
  const factory _Loaded({required final TaskModel task}) = _$LoadedImpl;

  TaskModel get task;

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorLoadingImplCopyWith<$Res> {
  factory _$$ErrorLoadingImplCopyWith(
          _$ErrorLoadingImpl value, $Res Function(_$ErrorLoadingImpl) then) =
      __$$ErrorLoadingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TaskModel task});

  $TaskModelCopyWith<$Res> get task;
}

/// @nodoc
class __$$ErrorLoadingImplCopyWithImpl<$Res>
    extends _$EmulatorScreenStatesCopyWithImpl<$Res, _$ErrorLoadingImpl>
    implements _$$ErrorLoadingImplCopyWith<$Res> {
  __$$ErrorLoadingImplCopyWithImpl(
      _$ErrorLoadingImpl _value, $Res Function(_$ErrorLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
  }) {
    return _then(_$ErrorLoadingImpl(
      task: null == task
          ? _value.task
          : task // ignore: cast_nullable_to_non_nullable
              as TaskModel,
    ));
  }

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskModelCopyWith<$Res> get task {
    return $TaskModelCopyWith<$Res>(_value.task, (value) {
      return _then(_value.copyWith(task: value));
    });
  }
}

/// @nodoc

class _$ErrorLoadingImpl implements _ErrorLoading {
  const _$ErrorLoadingImpl({required this.task});

  @override
  final TaskModel task;

  @override
  String toString() {
    return 'EmulatorScreenStates.errorLoading(task: $task)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorLoadingImpl &&
            (identical(other.task, task) || other.task == task));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task);

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorLoadingImplCopyWith<_$ErrorLoadingImpl> get copyWith =>
      __$$ErrorLoadingImplCopyWithImpl<_$ErrorLoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(TaskModel task) loaded,
    required TResult Function(TaskModel task) errorLoading,
    required TResult Function() searchingNext,
  }) {
    return errorLoading(task);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(TaskModel task)? loaded,
    TResult? Function(TaskModel task)? errorLoading,
    TResult? Function()? searchingNext,
  }) {
    return errorLoading?.call(task);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(TaskModel task)? loaded,
    TResult Function(TaskModel task)? errorLoading,
    TResult Function()? searchingNext,
    required TResult orElse(),
  }) {
    if (errorLoading != null) {
      return errorLoading(task);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_ErrorLoading value) errorLoading,
    required TResult Function(_SearchingNext value) searchingNext,
  }) {
    return errorLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_ErrorLoading value)? errorLoading,
    TResult? Function(_SearchingNext value)? searchingNext,
  }) {
    return errorLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_ErrorLoading value)? errorLoading,
    TResult Function(_SearchingNext value)? searchingNext,
    required TResult orElse(),
  }) {
    if (errorLoading != null) {
      return errorLoading(this);
    }
    return orElse();
  }
}

abstract class _ErrorLoading implements EmulatorScreenStates {
  const factory _ErrorLoading({required final TaskModel task}) =
      _$ErrorLoadingImpl;

  TaskModel get task;

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorLoadingImplCopyWith<_$ErrorLoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchingNextImplCopyWith<$Res> {
  factory _$$SearchingNextImplCopyWith(
          _$SearchingNextImpl value, $Res Function(_$SearchingNextImpl) then) =
      __$$SearchingNextImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SearchingNextImplCopyWithImpl<$Res>
    extends _$EmulatorScreenStatesCopyWithImpl<$Res, _$SearchingNextImpl>
    implements _$$SearchingNextImplCopyWith<$Res> {
  __$$SearchingNextImplCopyWithImpl(
      _$SearchingNextImpl _value, $Res Function(_$SearchingNextImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmulatorScreenStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SearchingNextImpl implements _SearchingNext {
  const _$SearchingNextImpl();

  @override
  String toString() {
    return 'EmulatorScreenStates.searchingNext()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SearchingNextImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(TaskModel task) loaded,
    required TResult Function(TaskModel task) errorLoading,
    required TResult Function() searchingNext,
  }) {
    return searchingNext();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(TaskModel task)? loaded,
    TResult? Function(TaskModel task)? errorLoading,
    TResult? Function()? searchingNext,
  }) {
    return searchingNext?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(TaskModel task)? loaded,
    TResult Function(TaskModel task)? errorLoading,
    TResult Function()? searchingNext,
    required TResult orElse(),
  }) {
    if (searchingNext != null) {
      return searchingNext();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_ErrorLoading value) errorLoading,
    required TResult Function(_SearchingNext value) searchingNext,
  }) {
    return searchingNext(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_ErrorLoading value)? errorLoading,
    TResult? Function(_SearchingNext value)? searchingNext,
  }) {
    return searchingNext?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_ErrorLoading value)? errorLoading,
    TResult Function(_SearchingNext value)? searchingNext,
    required TResult orElse(),
  }) {
    if (searchingNext != null) {
      return searchingNext(this);
    }
    return orElse();
  }
}

abstract class _SearchingNext implements EmulatorScreenStates {
  const factory _SearchingNext() = _$SearchingNextImpl;
}
