// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_goal_step_diary_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CreateGoalStepDiaryEntry {
  String get notes => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateGoalStepDiaryEntryCopyWith<CreateGoalStepDiaryEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateGoalStepDiaryEntryCopyWith<$Res> {
  factory $CreateGoalStepDiaryEntryCopyWith(CreateGoalStepDiaryEntry value,
          $Res Function(CreateGoalStepDiaryEntry) then) =
      _$CreateGoalStepDiaryEntryCopyWithImpl<$Res, CreateGoalStepDiaryEntry>;
  @useResult
  $Res call({String notes});
}

/// @nodoc
class _$CreateGoalStepDiaryEntryCopyWithImpl<$Res,
        $Val extends CreateGoalStepDiaryEntry>
    implements $CreateGoalStepDiaryEntryCopyWith<$Res> {
  _$CreateGoalStepDiaryEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notes = null,
  }) {
    return _then(_value.copyWith(
      notes: null == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateGoalStepDiaryEntryImplCopyWith<$Res>
    implements $CreateGoalStepDiaryEntryCopyWith<$Res> {
  factory _$$CreateGoalStepDiaryEntryImplCopyWith(
          _$CreateGoalStepDiaryEntryImpl value,
          $Res Function(_$CreateGoalStepDiaryEntryImpl) then) =
      __$$CreateGoalStepDiaryEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String notes});
}

/// @nodoc
class __$$CreateGoalStepDiaryEntryImplCopyWithImpl<$Res>
    extends _$CreateGoalStepDiaryEntryCopyWithImpl<$Res,
        _$CreateGoalStepDiaryEntryImpl>
    implements _$$CreateGoalStepDiaryEntryImplCopyWith<$Res> {
  __$$CreateGoalStepDiaryEntryImplCopyWithImpl(
      _$CreateGoalStepDiaryEntryImpl _value,
      $Res Function(_$CreateGoalStepDiaryEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notes = null,
  }) {
    return _then(_$CreateGoalStepDiaryEntryImpl(
      notes: null == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$CreateGoalStepDiaryEntryImpl implements _CreateGoalStepDiaryEntry {
  const _$CreateGoalStepDiaryEntryImpl({required this.notes});

  @override
  final String notes;

  @override
  String toString() {
    return 'CreateGoalStepDiaryEntry(notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateGoalStepDiaryEntryImpl &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, notes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateGoalStepDiaryEntryImplCopyWith<_$CreateGoalStepDiaryEntryImpl>
      get copyWith => __$$CreateGoalStepDiaryEntryImplCopyWithImpl<
          _$CreateGoalStepDiaryEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateGoalStepDiaryEntryImplToJson(
      this,
    );
  }
}

abstract class _CreateGoalStepDiaryEntry implements CreateGoalStepDiaryEntry {
  const factory _CreateGoalStepDiaryEntry({required final String notes}) =
      _$CreateGoalStepDiaryEntryImpl;

  @override
  String get notes;
  @override
  @JsonKey(ignore: true)
  _$$CreateGoalStepDiaryEntryImplCopyWith<_$CreateGoalStepDiaryEntryImpl>
      get copyWith => throw _privateConstructorUsedError;
}
