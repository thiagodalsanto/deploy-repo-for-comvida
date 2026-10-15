// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CreateGoal {
  String get goal => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateGoalCopyWith<CreateGoal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateGoalCopyWith<$Res> {
  factory $CreateGoalCopyWith(
          CreateGoal value, $Res Function(CreateGoal) then) =
      _$CreateGoalCopyWithImpl<$Res, CreateGoal>;
  @useResult
  $Res call({String goal});
}

/// @nodoc
class _$CreateGoalCopyWithImpl<$Res, $Val extends CreateGoal>
    implements $CreateGoalCopyWith<$Res> {
  _$CreateGoalCopyWithImpl(this._value, this._then);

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
abstract class _$$CreateGoalImplCopyWith<$Res>
    implements $CreateGoalCopyWith<$Res> {
  factory _$$CreateGoalImplCopyWith(
          _$CreateGoalImpl value, $Res Function(_$CreateGoalImpl) then) =
      __$$CreateGoalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String goal});
}

/// @nodoc
class __$$CreateGoalImplCopyWithImpl<$Res>
    extends _$CreateGoalCopyWithImpl<$Res, _$CreateGoalImpl>
    implements _$$CreateGoalImplCopyWith<$Res> {
  __$$CreateGoalImplCopyWithImpl(
      _$CreateGoalImpl _value, $Res Function(_$CreateGoalImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? goal = null,
  }) {
    return _then(_$CreateGoalImpl(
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
class _$CreateGoalImpl implements _CreateGoal {
  const _$CreateGoalImpl({required this.goal});

  @override
  final String goal;

  @override
  String toString() {
    return 'CreateGoal(goal: $goal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateGoalImpl &&
            (identical(other.goal, goal) || other.goal == goal));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, goal);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateGoalImplCopyWith<_$CreateGoalImpl> get copyWith =>
      __$$CreateGoalImplCopyWithImpl<_$CreateGoalImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateGoalImplToJson(
      this,
    );
  }
}

abstract class _CreateGoal implements CreateGoal {
  const factory _CreateGoal({required final String goal}) = _$CreateGoalImpl;

  @override
  String get goal;
  @override
  @JsonKey(ignore: true)
  _$$CreateGoalImplCopyWith<_$CreateGoalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
