// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$UpdateGoal {
  String get goal => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateGoalCopyWith<UpdateGoal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateGoalCopyWith<$Res> {
  factory $UpdateGoalCopyWith(
          UpdateGoal value, $Res Function(UpdateGoal) then) =
      _$UpdateGoalCopyWithImpl<$Res, UpdateGoal>;
  @useResult
  $Res call({String goal});
}

/// @nodoc
class _$UpdateGoalCopyWithImpl<$Res, $Val extends UpdateGoal>
    implements $UpdateGoalCopyWith<$Res> {
  _$UpdateGoalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? goal = null,
  }) {
    return _then(_value.copyWith(
      goal: null == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateGoalImplCopyWith<$Res>
    implements $UpdateGoalCopyWith<$Res> {
  factory _$$UpdateGoalImplCopyWith(
          _$UpdateGoalImpl value, $Res Function(_$UpdateGoalImpl) then) =
      __$$UpdateGoalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String goal});
}

/// @nodoc
class __$$UpdateGoalImplCopyWithImpl<$Res>
    extends _$UpdateGoalCopyWithImpl<$Res, _$UpdateGoalImpl>
    implements _$$UpdateGoalImplCopyWith<$Res> {
  __$$UpdateGoalImplCopyWithImpl(
      _$UpdateGoalImpl _value, $Res Function(_$UpdateGoalImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? goal = null,
  }) {
    return _then(_$UpdateGoalImpl(
      goal: null == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$UpdateGoalImpl implements _UpdateGoal {
  const _$UpdateGoalImpl({required this.goal});

  @override
  final String goal;

  @override
  String toString() {
    return 'UpdateGoal(goal: $goal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateGoalImpl &&
            (identical(other.goal, goal) || other.goal == goal));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, goal);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateGoalImplCopyWith<_$UpdateGoalImpl> get copyWith =>
      __$$UpdateGoalImplCopyWithImpl<_$UpdateGoalImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateGoalImplToJson(
      this,
    );
  }
}

abstract class _UpdateGoal implements UpdateGoal {
  const factory _UpdateGoal({required final String goal}) = _$UpdateGoalImpl;

  @override
  String get goal;
  @override
  @JsonKey(ignore: true)
  _$$UpdateGoalImplCopyWith<_$UpdateGoalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
