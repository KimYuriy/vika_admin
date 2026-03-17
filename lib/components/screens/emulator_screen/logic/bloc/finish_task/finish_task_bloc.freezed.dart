// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finish_task_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$FinishTaskEvents {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)
        setCurrentTask,
    required TResult Function(int id, bool newValue) clickAction,
    required TResult Function(String passCode) checkPassCode,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)?
        setCurrentTask,
    TResult? Function(int id, bool newValue)? clickAction,
    TResult? Function(String passCode)? checkPassCode,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)?
        setCurrentTask,
    TResult Function(int id, bool newValue)? clickAction,
    TResult Function(String passCode)? checkPassCode,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetCurrentTask value) setCurrentTask,
    required TResult Function(_ClickAction value) clickAction,
    required TResult Function(_CheckPassCode value) checkPassCode,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetCurrentTask value)? setCurrentTask,
    TResult? Function(_ClickAction value)? clickAction,
    TResult? Function(_CheckPassCode value)? checkPassCode,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetCurrentTask value)? setCurrentTask,
    TResult Function(_ClickAction value)? clickAction,
    TResult Function(_CheckPassCode value)? checkPassCode,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinishTaskEventsCopyWith<$Res> {
  factory $FinishTaskEventsCopyWith(
          FinishTaskEvents value, $Res Function(FinishTaskEvents) then) =
      _$FinishTaskEventsCopyWithImpl<$Res, FinishTaskEvents>;
}

/// @nodoc
class _$FinishTaskEventsCopyWithImpl<$Res, $Val extends FinishTaskEvents>
    implements $FinishTaskEventsCopyWith<$Res> {
  _$FinishTaskEventsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SetCurrentTaskImplCopyWith<$Res> {
  factory _$$SetCurrentTaskImplCopyWith(_$SetCurrentTaskImpl value,
          $Res Function(_$SetCurrentTaskImpl) then) =
      __$$SetCurrentTaskImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TaskModel currentTask, List<ConditionModel>? passedActions});

  $TaskModelCopyWith<$Res> get currentTask;
}

/// @nodoc
class __$$SetCurrentTaskImplCopyWithImpl<$Res>
    extends _$FinishTaskEventsCopyWithImpl<$Res, _$SetCurrentTaskImpl>
    implements _$$SetCurrentTaskImplCopyWith<$Res> {
  __$$SetCurrentTaskImplCopyWithImpl(
      _$SetCurrentTaskImpl _value, $Res Function(_$SetCurrentTaskImpl) _then)
      : super(_value, _then);

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentTask = null,
    Object? passedActions = freezed,
  }) {
    return _then(_$SetCurrentTaskImpl(
      currentTask: null == currentTask
          ? _value.currentTask
          : currentTask // ignore: cast_nullable_to_non_nullable
              as TaskModel,
      passedActions: freezed == passedActions
          ? _value._passedActions
          : passedActions // ignore: cast_nullable_to_non_nullable
              as List<ConditionModel>?,
    ));
  }

  /// Create a copy of FinishTaskEvents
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

class _$SetCurrentTaskImpl implements _SetCurrentTask {
  const _$SetCurrentTaskImpl(
      {required this.currentTask,
      final List<ConditionModel>? passedActions = null})
      : _passedActions = passedActions;

  @override
  final TaskModel currentTask;
  final List<ConditionModel>? _passedActions;
  @override
  @JsonKey()
  List<ConditionModel>? get passedActions {
    final value = _passedActions;
    if (value == null) return null;
    if (_passedActions is EqualUnmodifiableListView) return _passedActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'FinishTaskEvents.setCurrentTask(currentTask: $currentTask, passedActions: $passedActions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetCurrentTaskImpl &&
            (identical(other.currentTask, currentTask) ||
                other.currentTask == currentTask) &&
            const DeepCollectionEquality()
                .equals(other._passedActions, _passedActions));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentTask,
      const DeepCollectionEquality().hash(_passedActions));

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetCurrentTaskImplCopyWith<_$SetCurrentTaskImpl> get copyWith =>
      __$$SetCurrentTaskImplCopyWithImpl<_$SetCurrentTaskImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)
        setCurrentTask,
    required TResult Function(int id, bool newValue) clickAction,
    required TResult Function(String passCode) checkPassCode,
  }) {
    return setCurrentTask(currentTask, passedActions);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)?
        setCurrentTask,
    TResult? Function(int id, bool newValue)? clickAction,
    TResult? Function(String passCode)? checkPassCode,
  }) {
    return setCurrentTask?.call(currentTask, passedActions);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)?
        setCurrentTask,
    TResult Function(int id, bool newValue)? clickAction,
    TResult Function(String passCode)? checkPassCode,
    required TResult orElse(),
  }) {
    if (setCurrentTask != null) {
      return setCurrentTask(currentTask, passedActions);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetCurrentTask value) setCurrentTask,
    required TResult Function(_ClickAction value) clickAction,
    required TResult Function(_CheckPassCode value) checkPassCode,
  }) {
    return setCurrentTask(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetCurrentTask value)? setCurrentTask,
    TResult? Function(_ClickAction value)? clickAction,
    TResult? Function(_CheckPassCode value)? checkPassCode,
  }) {
    return setCurrentTask?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetCurrentTask value)? setCurrentTask,
    TResult Function(_ClickAction value)? clickAction,
    TResult Function(_CheckPassCode value)? checkPassCode,
    required TResult orElse(),
  }) {
    if (setCurrentTask != null) {
      return setCurrentTask(this);
    }
    return orElse();
  }
}

abstract class _SetCurrentTask implements FinishTaskEvents {
  const factory _SetCurrentTask(
      {required final TaskModel currentTask,
      final List<ConditionModel>? passedActions}) = _$SetCurrentTaskImpl;

  TaskModel get currentTask;
  List<ConditionModel>? get passedActions;

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetCurrentTaskImplCopyWith<_$SetCurrentTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ClickActionImplCopyWith<$Res> {
  factory _$$ClickActionImplCopyWith(
          _$ClickActionImpl value, $Res Function(_$ClickActionImpl) then) =
      __$$ClickActionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id, bool newValue});
}

/// @nodoc
class __$$ClickActionImplCopyWithImpl<$Res>
    extends _$FinishTaskEventsCopyWithImpl<$Res, _$ClickActionImpl>
    implements _$$ClickActionImplCopyWith<$Res> {
  __$$ClickActionImplCopyWithImpl(
      _$ClickActionImpl _value, $Res Function(_$ClickActionImpl) _then)
      : super(_value, _then);

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? newValue = null,
  }) {
    return _then(_$ClickActionImpl(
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

class _$ClickActionImpl implements _ClickAction {
  const _$ClickActionImpl({required this.id, required this.newValue});

  @override
  final int id;
  @override
  final bool newValue;

  @override
  String toString() {
    return 'FinishTaskEvents.clickAction(id: $id, newValue: $newValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClickActionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.newValue, newValue) ||
                other.newValue == newValue));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, newValue);

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClickActionImplCopyWith<_$ClickActionImpl> get copyWith =>
      __$$ClickActionImplCopyWithImpl<_$ClickActionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)
        setCurrentTask,
    required TResult Function(int id, bool newValue) clickAction,
    required TResult Function(String passCode) checkPassCode,
  }) {
    return clickAction(id, newValue);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)?
        setCurrentTask,
    TResult? Function(int id, bool newValue)? clickAction,
    TResult? Function(String passCode)? checkPassCode,
  }) {
    return clickAction?.call(id, newValue);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)?
        setCurrentTask,
    TResult Function(int id, bool newValue)? clickAction,
    TResult Function(String passCode)? checkPassCode,
    required TResult orElse(),
  }) {
    if (clickAction != null) {
      return clickAction(id, newValue);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetCurrentTask value) setCurrentTask,
    required TResult Function(_ClickAction value) clickAction,
    required TResult Function(_CheckPassCode value) checkPassCode,
  }) {
    return clickAction(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetCurrentTask value)? setCurrentTask,
    TResult? Function(_ClickAction value)? clickAction,
    TResult? Function(_CheckPassCode value)? checkPassCode,
  }) {
    return clickAction?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetCurrentTask value)? setCurrentTask,
    TResult Function(_ClickAction value)? clickAction,
    TResult Function(_CheckPassCode value)? checkPassCode,
    required TResult orElse(),
  }) {
    if (clickAction != null) {
      return clickAction(this);
    }
    return orElse();
  }
}

abstract class _ClickAction implements FinishTaskEvents {
  const factory _ClickAction(
      {required final int id,
      required final bool newValue}) = _$ClickActionImpl;

  int get id;
  bool get newValue;

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClickActionImplCopyWith<_$ClickActionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CheckPassCodeImplCopyWith<$Res> {
  factory _$$CheckPassCodeImplCopyWith(
          _$CheckPassCodeImpl value, $Res Function(_$CheckPassCodeImpl) then) =
      __$$CheckPassCodeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String passCode});
}

/// @nodoc
class __$$CheckPassCodeImplCopyWithImpl<$Res>
    extends _$FinishTaskEventsCopyWithImpl<$Res, _$CheckPassCodeImpl>
    implements _$$CheckPassCodeImplCopyWith<$Res> {
  __$$CheckPassCodeImplCopyWithImpl(
      _$CheckPassCodeImpl _value, $Res Function(_$CheckPassCodeImpl) _then)
      : super(_value, _then);

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passCode = null,
  }) {
    return _then(_$CheckPassCodeImpl(
      passCode: null == passCode
          ? _value.passCode
          : passCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$CheckPassCodeImpl implements _CheckPassCode {
  const _$CheckPassCodeImpl({required this.passCode});

  @override
  final String passCode;

  @override
  String toString() {
    return 'FinishTaskEvents.checkPassCode(passCode: $passCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckPassCodeImpl &&
            (identical(other.passCode, passCode) ||
                other.passCode == passCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, passCode);

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckPassCodeImplCopyWith<_$CheckPassCodeImpl> get copyWith =>
      __$$CheckPassCodeImplCopyWithImpl<_$CheckPassCodeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)
        setCurrentTask,
    required TResult Function(int id, bool newValue) clickAction,
    required TResult Function(String passCode) checkPassCode,
  }) {
    return checkPassCode(passCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)?
        setCurrentTask,
    TResult? Function(int id, bool newValue)? clickAction,
    TResult? Function(String passCode)? checkPassCode,
  }) {
    return checkPassCode?.call(passCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            TaskModel currentTask, List<ConditionModel>? passedActions)?
        setCurrentTask,
    TResult Function(int id, bool newValue)? clickAction,
    TResult Function(String passCode)? checkPassCode,
    required TResult orElse(),
  }) {
    if (checkPassCode != null) {
      return checkPassCode(passCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SetCurrentTask value) setCurrentTask,
    required TResult Function(_ClickAction value) clickAction,
    required TResult Function(_CheckPassCode value) checkPassCode,
  }) {
    return checkPassCode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SetCurrentTask value)? setCurrentTask,
    TResult? Function(_ClickAction value)? clickAction,
    TResult? Function(_CheckPassCode value)? checkPassCode,
  }) {
    return checkPassCode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SetCurrentTask value)? setCurrentTask,
    TResult Function(_ClickAction value)? clickAction,
    TResult Function(_CheckPassCode value)? checkPassCode,
    required TResult orElse(),
  }) {
    if (checkPassCode != null) {
      return checkPassCode(this);
    }
    return orElse();
  }
}

abstract class _CheckPassCode implements FinishTaskEvents {
  const factory _CheckPassCode({required final String passCode}) =
      _$CheckPassCodeImpl;

  String get passCode;

  /// Create a copy of FinishTaskEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckPassCodeImplCopyWith<_$CheckPassCodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FinishTaskStates {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(
            List<ConditionModel> passedActions, TaskModel currentTask)
        dataUpdated,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeChecked,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeFailed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(
            List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_DataUpdated value) dataUpdated,
    required TResult Function(_PassCodeChecked value) passCodeChecked,
    required TResult Function(_PassCodeFailed value) passCodeFailed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_DataUpdated value)? dataUpdated,
    TResult? Function(_PassCodeChecked value)? passCodeChecked,
    TResult? Function(_PassCodeFailed value)? passCodeFailed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_DataUpdated value)? dataUpdated,
    TResult Function(_PassCodeChecked value)? passCodeChecked,
    TResult Function(_PassCodeFailed value)? passCodeFailed,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinishTaskStatesCopyWith<$Res> {
  factory $FinishTaskStatesCopyWith(
          FinishTaskStates value, $Res Function(FinishTaskStates) then) =
      _$FinishTaskStatesCopyWithImpl<$Res, FinishTaskStates>;
}

/// @nodoc
class _$FinishTaskStatesCopyWithImpl<$Res, $Val extends FinishTaskStates>
    implements $FinishTaskStatesCopyWith<$Res> {
  _$FinishTaskStatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinishTaskStates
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
    extends _$FinishTaskStatesCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of FinishTaskStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'FinishTaskStates.loading()';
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
    required TResult Function(
            List<ConditionModel> passedActions, TaskModel currentTask)
        dataUpdated,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeChecked,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeFailed,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(
            List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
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
    required TResult Function(_PassCodeChecked value) passCodeChecked,
    required TResult Function(_PassCodeFailed value) passCodeFailed,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_DataUpdated value)? dataUpdated,
    TResult? Function(_PassCodeChecked value)? passCodeChecked,
    TResult? Function(_PassCodeFailed value)? passCodeFailed,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_DataUpdated value)? dataUpdated,
    TResult Function(_PassCodeChecked value)? passCodeChecked,
    TResult Function(_PassCodeFailed value)? passCodeFailed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements FinishTaskStates {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$DataUpdatedImplCopyWith<$Res> {
  factory _$$DataUpdatedImplCopyWith(
          _$DataUpdatedImpl value, $Res Function(_$DataUpdatedImpl) then) =
      __$$DataUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<ConditionModel> passedActions, TaskModel currentTask});

  $TaskModelCopyWith<$Res> get currentTask;
}

/// @nodoc
class __$$DataUpdatedImplCopyWithImpl<$Res>
    extends _$FinishTaskStatesCopyWithImpl<$Res, _$DataUpdatedImpl>
    implements _$$DataUpdatedImplCopyWith<$Res> {
  __$$DataUpdatedImplCopyWithImpl(
      _$DataUpdatedImpl _value, $Res Function(_$DataUpdatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of FinishTaskStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passedActions = null,
    Object? currentTask = null,
  }) {
    return _then(_$DataUpdatedImpl(
      passedActions: null == passedActions
          ? _value._passedActions
          : passedActions // ignore: cast_nullable_to_non_nullable
              as List<ConditionModel>,
      currentTask: null == currentTask
          ? _value.currentTask
          : currentTask // ignore: cast_nullable_to_non_nullable
              as TaskModel,
    ));
  }

  /// Create a copy of FinishTaskStates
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

class _$DataUpdatedImpl implements _DataUpdated {
  const _$DataUpdatedImpl(
      {required final List<ConditionModel> passedActions,
      required this.currentTask})
      : _passedActions = passedActions;

  final List<ConditionModel> _passedActions;
  @override
  List<ConditionModel> get passedActions {
    if (_passedActions is EqualUnmodifiableListView) return _passedActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_passedActions);
  }

  @override
  final TaskModel currentTask;

  @override
  String toString() {
    return 'FinishTaskStates.dataUpdated(passedActions: $passedActions, currentTask: $currentTask)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataUpdatedImpl &&
            const DeepCollectionEquality()
                .equals(other._passedActions, _passedActions) &&
            (identical(other.currentTask, currentTask) ||
                other.currentTask == currentTask));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_passedActions), currentTask);

  /// Create a copy of FinishTaskStates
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
    required TResult Function(
            List<ConditionModel> passedActions, TaskModel currentTask)
        dataUpdated,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeChecked,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeFailed,
  }) {
    return dataUpdated(passedActions, currentTask);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(
            List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
  }) {
    return dataUpdated?.call(passedActions, currentTask);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
    required TResult orElse(),
  }) {
    if (dataUpdated != null) {
      return dataUpdated(passedActions, currentTask);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_DataUpdated value) dataUpdated,
    required TResult Function(_PassCodeChecked value) passCodeChecked,
    required TResult Function(_PassCodeFailed value) passCodeFailed,
  }) {
    return dataUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_DataUpdated value)? dataUpdated,
    TResult? Function(_PassCodeChecked value)? passCodeChecked,
    TResult? Function(_PassCodeFailed value)? passCodeFailed,
  }) {
    return dataUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_DataUpdated value)? dataUpdated,
    TResult Function(_PassCodeChecked value)? passCodeChecked,
    TResult Function(_PassCodeFailed value)? passCodeFailed,
    required TResult orElse(),
  }) {
    if (dataUpdated != null) {
      return dataUpdated(this);
    }
    return orElse();
  }
}

abstract class _DataUpdated implements FinishTaskStates {
  const factory _DataUpdated(
      {required final List<ConditionModel> passedActions,
      required final TaskModel currentTask}) = _$DataUpdatedImpl;

  List<ConditionModel> get passedActions;
  TaskModel get currentTask;

  /// Create a copy of FinishTaskStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataUpdatedImplCopyWith<_$DataUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PassCodeCheckedImplCopyWith<$Res> {
  factory _$$PassCodeCheckedImplCopyWith(_$PassCodeCheckedImpl value,
          $Res Function(_$PassCodeCheckedImpl) then) =
      __$$PassCodeCheckedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TaskModel currentTask, List<ConditionModel> passedActions});

  $TaskModelCopyWith<$Res> get currentTask;
}

/// @nodoc
class __$$PassCodeCheckedImplCopyWithImpl<$Res>
    extends _$FinishTaskStatesCopyWithImpl<$Res, _$PassCodeCheckedImpl>
    implements _$$PassCodeCheckedImplCopyWith<$Res> {
  __$$PassCodeCheckedImplCopyWithImpl(
      _$PassCodeCheckedImpl _value, $Res Function(_$PassCodeCheckedImpl) _then)
      : super(_value, _then);

  /// Create a copy of FinishTaskStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentTask = null,
    Object? passedActions = null,
  }) {
    return _then(_$PassCodeCheckedImpl(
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

  /// Create a copy of FinishTaskStates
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

class _$PassCodeCheckedImpl implements _PassCodeChecked {
  const _$PassCodeCheckedImpl(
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
    return 'FinishTaskStates.passCodeChecked(currentTask: $currentTask, passedActions: $passedActions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PassCodeCheckedImpl &&
            (identical(other.currentTask, currentTask) ||
                other.currentTask == currentTask) &&
            const DeepCollectionEquality()
                .equals(other._passedActions, _passedActions));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentTask,
      const DeepCollectionEquality().hash(_passedActions));

  /// Create a copy of FinishTaskStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PassCodeCheckedImplCopyWith<_$PassCodeCheckedImpl> get copyWith =>
      __$$PassCodeCheckedImplCopyWithImpl<_$PassCodeCheckedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(
            List<ConditionModel> passedActions, TaskModel currentTask)
        dataUpdated,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeChecked,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeFailed,
  }) {
    return passCodeChecked(currentTask, passedActions);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(
            List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
  }) {
    return passCodeChecked?.call(currentTask, passedActions);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
    required TResult orElse(),
  }) {
    if (passCodeChecked != null) {
      return passCodeChecked(currentTask, passedActions);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_DataUpdated value) dataUpdated,
    required TResult Function(_PassCodeChecked value) passCodeChecked,
    required TResult Function(_PassCodeFailed value) passCodeFailed,
  }) {
    return passCodeChecked(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_DataUpdated value)? dataUpdated,
    TResult? Function(_PassCodeChecked value)? passCodeChecked,
    TResult? Function(_PassCodeFailed value)? passCodeFailed,
  }) {
    return passCodeChecked?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_DataUpdated value)? dataUpdated,
    TResult Function(_PassCodeChecked value)? passCodeChecked,
    TResult Function(_PassCodeFailed value)? passCodeFailed,
    required TResult orElse(),
  }) {
    if (passCodeChecked != null) {
      return passCodeChecked(this);
    }
    return orElse();
  }
}

abstract class _PassCodeChecked implements FinishTaskStates {
  const factory _PassCodeChecked(
          {required final TaskModel currentTask,
          required final List<ConditionModel> passedActions}) =
      _$PassCodeCheckedImpl;

  TaskModel get currentTask;
  List<ConditionModel> get passedActions;

  /// Create a copy of FinishTaskStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PassCodeCheckedImplCopyWith<_$PassCodeCheckedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PassCodeFailedImplCopyWith<$Res> {
  factory _$$PassCodeFailedImplCopyWith(_$PassCodeFailedImpl value,
          $Res Function(_$PassCodeFailedImpl) then) =
      __$$PassCodeFailedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TaskModel currentTask, List<ConditionModel> passedActions});

  $TaskModelCopyWith<$Res> get currentTask;
}

/// @nodoc
class __$$PassCodeFailedImplCopyWithImpl<$Res>
    extends _$FinishTaskStatesCopyWithImpl<$Res, _$PassCodeFailedImpl>
    implements _$$PassCodeFailedImplCopyWith<$Res> {
  __$$PassCodeFailedImplCopyWithImpl(
      _$PassCodeFailedImpl _value, $Res Function(_$PassCodeFailedImpl) _then)
      : super(_value, _then);

  /// Create a copy of FinishTaskStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentTask = null,
    Object? passedActions = null,
  }) {
    return _then(_$PassCodeFailedImpl(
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

  /// Create a copy of FinishTaskStates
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

class _$PassCodeFailedImpl implements _PassCodeFailed {
  const _$PassCodeFailedImpl(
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
    return 'FinishTaskStates.passCodeFailed(currentTask: $currentTask, passedActions: $passedActions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PassCodeFailedImpl &&
            (identical(other.currentTask, currentTask) ||
                other.currentTask == currentTask) &&
            const DeepCollectionEquality()
                .equals(other._passedActions, _passedActions));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentTask,
      const DeepCollectionEquality().hash(_passedActions));

  /// Create a copy of FinishTaskStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PassCodeFailedImplCopyWith<_$PassCodeFailedImpl> get copyWith =>
      __$$PassCodeFailedImplCopyWithImpl<_$PassCodeFailedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(
            List<ConditionModel> passedActions, TaskModel currentTask)
        dataUpdated,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeChecked,
    required TResult Function(
            TaskModel currentTask, List<ConditionModel> passedActions)
        passCodeFailed,
  }) {
    return passCodeFailed(currentTask, passedActions);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(
            List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult? Function(
            TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
  }) {
    return passCodeFailed?.call(currentTask, passedActions);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<ConditionModel> passedActions, TaskModel currentTask)?
        dataUpdated,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeChecked,
    TResult Function(TaskModel currentTask, List<ConditionModel> passedActions)?
        passCodeFailed,
    required TResult orElse(),
  }) {
    if (passCodeFailed != null) {
      return passCodeFailed(currentTask, passedActions);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_DataUpdated value) dataUpdated,
    required TResult Function(_PassCodeChecked value) passCodeChecked,
    required TResult Function(_PassCodeFailed value) passCodeFailed,
  }) {
    return passCodeFailed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_DataUpdated value)? dataUpdated,
    TResult? Function(_PassCodeChecked value)? passCodeChecked,
    TResult? Function(_PassCodeFailed value)? passCodeFailed,
  }) {
    return passCodeFailed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_DataUpdated value)? dataUpdated,
    TResult Function(_PassCodeChecked value)? passCodeChecked,
    TResult Function(_PassCodeFailed value)? passCodeFailed,
    required TResult orElse(),
  }) {
    if (passCodeFailed != null) {
      return passCodeFailed(this);
    }
    return orElse();
  }
}

abstract class _PassCodeFailed implements FinishTaskStates {
  const factory _PassCodeFailed(
          {required final TaskModel currentTask,
          required final List<ConditionModel> passedActions}) =
      _$PassCodeFailedImpl;

  TaskModel get currentTask;
  List<ConditionModel> get passedActions;

  /// Create a copy of FinishTaskStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PassCodeFailedImplCopyWith<_$PassCodeFailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
