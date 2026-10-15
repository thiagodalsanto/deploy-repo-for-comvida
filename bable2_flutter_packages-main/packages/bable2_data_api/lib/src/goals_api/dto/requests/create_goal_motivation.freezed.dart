// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_goal_motivation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CreateGoalMotivation {
  String get description => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateGoalMotivationCopyWith<CreateGoalMotivation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateGoalMotivationCopyWith<$Res> {
  factory $CreateGoalMotivationCopyWith(CreateGoalMotivation value,
          $Res Function(CreateGoalMotivation) then) =
      _$CreateGoalMotivationCopyWithImpl<$Res, CreateGoalMotivation>;
  @useResult
  $Res call({String description});
}

/// @nodoc
class _$CreateGoalMotivationCopyWithImpl<$Res,
        $Val extends CreateGoalMotivation>
    implements $CreateGoalMotivationCopyWith<$Res> {
  _$CreateGoalMotivationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
  }) {
    return _then(_value.copyWith(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateGoalMotivationImplCopyWith<$Res>
    implements $CreateGoalMotivationCopyWith<$Res> {
  factory _$$CreateGoalMotivationImplCopyWith(_$CreateGoalMotivationImpl value,
          $Res Function(_$CreateGoalMotivationImpl) then) =
      __$$CreateGoalMotivationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String description});
}

/// @nodoc
class __$$CreateGoalMotivationImplCopyWithImpl<$Res>
    extends _$CreateGoalMotivationCopyWithImpl<$Res, _$CreateGoalMotivationImpl>
    implements _$$CreateGoalMotivationImplCopyWith<$Res> {
  __$$CreateGoalMotivationImplCopyWithImpl(_$CreateGoalMotivationImpl _value,
      $Res Function(_$CreateGoalMotivationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
  }) {
    return _then(_$CreateGoalMotivationImpl(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$CreateGoalMotivationImpl implements _CreateGoalMotivation {
  const _$CreateGoalMotivationImpl({required this.description});

  @override
  final String description;

  @override
  String toString() {
    return 'CreateGoalMotivation(description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateGoalMotivationImpl &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateGoalMotivationImplCopyWith<_$CreateGoalMotivationImpl>
      get copyWith =>
          __$$CreateGoalMotivationImplCopyWithImpl<_$CreateGoalMotivationImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateGoalMotivationImplToJson(
      this,
    );
  }
}

abstract class _CreateGoalMotivation implements CreateGoalMotivation {
  const factory _CreateGoalMotivation({required final String description}) =
      _$CreateGoalMotivationImpl;

  @override
  String get description;
  @override
  @JsonKey(ignore: true)
  _$$CreateGoalMotivationImplCopyWith<_$CreateGoalMotivationImpl>
      get copyWith => throw _privateConstructorUsedError;
}
