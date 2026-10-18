// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_diary_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$UpdateDiaryEntry {
  String? get notes => throw _privateConstructorUsedError;
  CreateUpdateDiaryEntryExtraFields get extraFields =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateDiaryEntryCopyWith<UpdateDiaryEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateDiaryEntryCopyWith<$Res> {
  factory $UpdateDiaryEntryCopyWith(
          UpdateDiaryEntry value, $Res Function(UpdateDiaryEntry) then) =
      _$UpdateDiaryEntryCopyWithImpl<$Res, UpdateDiaryEntry>;
  @useResult
  $Res call({String? notes, CreateUpdateDiaryEntryExtraFields extraFields});

  $CreateUpdateDiaryEntryExtraFieldsCopyWith<$Res> get extraFields;
}

/// @nodoc
class _$UpdateDiaryEntryCopyWithImpl<$Res, $Val extends UpdateDiaryEntry>
    implements $UpdateDiaryEntryCopyWith<$Res> {
  _$UpdateDiaryEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notes = freezed,
    Object? extraFields = null,
  }) {
    return _then(_value.copyWith(
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      extraFields: null == extraFields
          ? _value.extraFields
          : extraFields // ignore: cast_nullable_to_non_nullable
              as CreateUpdateDiaryEntryExtraFields,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CreateUpdateDiaryEntryExtraFieldsCopyWith<$Res> get extraFields {
    return $CreateUpdateDiaryEntryExtraFieldsCopyWith<$Res>(_value.extraFields,
        (value) {
      return _then(_value.copyWith(extraFields: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UpdateDiaryEntryImplCopyWith<$Res>
    implements $UpdateDiaryEntryCopyWith<$Res> {
  factory _$$UpdateDiaryEntryImplCopyWith(_$UpdateDiaryEntryImpl value,
          $Res Function(_$UpdateDiaryEntryImpl) then) =
      __$$UpdateDiaryEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? notes, CreateUpdateDiaryEntryExtraFields extraFields});

  @override
  $CreateUpdateDiaryEntryExtraFieldsCopyWith<$Res> get extraFields;
}

/// @nodoc
class __$$UpdateDiaryEntryImplCopyWithImpl<$Res>
    extends _$UpdateDiaryEntryCopyWithImpl<$Res, _$UpdateDiaryEntryImpl>
    implements _$$UpdateDiaryEntryImplCopyWith<$Res> {
  __$$UpdateDiaryEntryImplCopyWithImpl(_$UpdateDiaryEntryImpl _value,
      $Res Function(_$UpdateDiaryEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notes = freezed,
    Object? extraFields = null,
  }) {
    return _then(_$UpdateDiaryEntryImpl(
      freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      null == extraFields
          ? _value.extraFields
          : extraFields // ignore: cast_nullable_to_non_nullable
              as CreateUpdateDiaryEntryExtraFields,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
    explicitToJson: true)
class _$UpdateDiaryEntryImpl implements _UpdateDiaryEntry {
  const _$UpdateDiaryEntryImpl(this.notes, this.extraFields);

  @override
  final String? notes;
  @override
  final CreateUpdateDiaryEntryExtraFields extraFields;

  @override
  String toString() {
    return 'UpdateDiaryEntry(notes: $notes, extraFields: $extraFields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateDiaryEntryImpl &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.extraFields, extraFields) ||
                other.extraFields == extraFields));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, notes, extraFields);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateDiaryEntryImplCopyWith<_$UpdateDiaryEntryImpl> get copyWith =>
      __$$UpdateDiaryEntryImplCopyWithImpl<_$UpdateDiaryEntryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateDiaryEntryImplToJson(
      this,
    );
  }
}

abstract class _UpdateDiaryEntry implements UpdateDiaryEntry {
  const factory _UpdateDiaryEntry(final String? notes,
          final CreateUpdateDiaryEntryExtraFields extraFields) =
      _$UpdateDiaryEntryImpl;

  @override
  String? get notes;
  @override
  CreateUpdateDiaryEntryExtraFields get extraFields;
  @override
  @JsonKey(ignore: true)
  _$$UpdateDiaryEntryImplCopyWith<_$UpdateDiaryEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
