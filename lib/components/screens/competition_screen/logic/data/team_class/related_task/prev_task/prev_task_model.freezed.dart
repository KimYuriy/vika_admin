// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prev_task_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PreviousTaskModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get serialNumber => throw _privateConstructorUsedError;

  /// Create a copy of PreviousTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PreviousTaskModelCopyWith<PreviousTaskModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PreviousTaskModelCopyWith<$Res> {
  factory $PreviousTaskModelCopyWith(
          PreviousTaskModel value, $Res Function(PreviousTaskModel) then) =
      _$PreviousTaskModelCopyWithImpl<$Res, PreviousTaskModel>;
  @useResult
  $Res call({int id, String name, String serialNumber});
}

/// @nodoc
class _$PreviousTaskModelCopyWithImpl<$Res, $Val extends PreviousTaskModel>
    implements $PreviousTaskModelCopyWith<$Res> {
  _$PreviousTaskModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PreviousTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? serialNumber = null,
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
      serialNumber: null == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PreviousTaskModelImplCopyWith<$Res>
    implements $PreviousTaskModelCopyWith<$Res> {
  factory _$$PreviousTaskModelImplCopyWith(_$PreviousTaskModelImpl value,
          $Res Function(_$PreviousTaskModelImpl) then) =
      __$$PreviousTaskModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String serialNumber});
}

/// @nodoc
class __$$PreviousTaskModelImplCopyWithImpl<$Res>
    extends _$PreviousTaskModelCopyWithImpl<$Res, _$PreviousTaskModelImpl>
    implements _$$PreviousTaskModelImplCopyWith<$Res> {
  __$$PreviousTaskModelImplCopyWithImpl(_$PreviousTaskModelImpl _value,
      $Res Function(_$PreviousTaskModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PreviousTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? serialNumber = null,
  }) {
    return _then(_$PreviousTaskModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      serialNumber: null == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PreviousTaskModelImpl implements _PreviousTaskModel {
  const _$PreviousTaskModelImpl(
      {required this.id, required this.name, required this.serialNumber});

  @override
  final int id;
  @override
  final String name;
  @override
  final String serialNumber;

  @override
  String toString() {
    return 'PreviousTaskModel(id: $id, name: $name, serialNumber: $serialNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PreviousTaskModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, serialNumber);

  /// Create a copy of PreviousTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PreviousTaskModelImplCopyWith<_$PreviousTaskModelImpl> get copyWith =>
      __$$PreviousTaskModelImplCopyWithImpl<_$PreviousTaskModelImpl>(
          this, _$identity);
}

abstract class _PreviousTaskModel implements PreviousTaskModel {
  const factory _PreviousTaskModel(
      {required final int id,
      required final String name,
      required final String serialNumber}) = _$PreviousTaskModelImpl;

  @override
  int get id;
  @override
  String get name;
  @override
  String get serialNumber;

  /// Create a copy of PreviousTaskModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PreviousTaskModelImplCopyWith<_$PreviousTaskModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
