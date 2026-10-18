// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_diary_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CreateDiaryEntry {
  String? get notes => throw _privateConstructorUsedError;
  CreateUpdateDiaryEntryExtraFields get extraFields =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateDiaryEntryCopyWith<CreateDiaryEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateDiaryEntryCopyWith<$Res> {
  factory $CreateDiaryEntryCopyWith(
          CreateDiaryEntry value, $Res Function(CreateDiaryEntry) then) =
      _$CreateDiaryEntryCopyWithImpl<$Res, CreateDiaryEntry>;
  @useResult
  $Res call({String? notes, CreateUpdateDiaryEntryExtraFields extraFields});

  $CreateUpdateDiaryEntryExtraFieldsCopyWith<$Res> get extraFields;
}

/// @nodoc
class _$CreateDiaryEntryCopyWithImpl<$Res, $Val extends CreateDiaryEntry>
    implements $CreateDiaryEntryCopyWith<$Res> {
  _$CreateDiaryEntryCopyWithImpl(this._value, this._then);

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
abstract class _$$CreateDiaryEntryImplCopyWith<$Res>
    implements $CreateDiaryEntryCopyWith<$Res> {
  factory _$$CreateDiaryEntryImplCopyWith(_$CreateDiaryEntryImpl value,
          $Res Function(_$CreateDiaryEntryImpl) then) =
      __$$CreateDiaryEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? notes, CreateUpdateDiaryEntryExtraFields extraFields});

  @override
  $CreateUpdateDiaryEntryExtraFieldsCopyWith<$Res> get extraFields;
}

/// @nodoc
class __$$CreateDiaryEntryImplCopyWithImpl<$Res>
    extends _$CreateDiaryEntryCopyWithImpl<$Res, _$CreateDiaryEntryImpl>
    implements _$$CreateDiaryEntryImplCopyWith<$Res> {
  __$$CreateDiaryEntryImplCopyWithImpl(_$CreateDiaryEntryImpl _value,
      $Res Function(_$CreateDiaryEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notes = freezed,
    Object? extraFields = null,
  }) {
    return _then(_$CreateDiaryEntryImpl(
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
class _$CreateDiaryEntryImpl implements _CreateDiaryEntry {
  const _$CreateDiaryEntryImpl(this.notes, this.extraFields);

  @override
  final String? notes;
  @override
  final CreateUpdateDiaryEntryExtraFields extraFields;

  @override
  String toString() {
    return 'CreateDiaryEntry(notes: $notes, extraFields: $extraFields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateDiaryEntryImpl &&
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
  _$$CreateDiaryEntryImplCopyWith<_$CreateDiaryEntryImpl> get copyWith =>
      __$$CreateDiaryEntryImplCopyWithImpl<_$CreateDiaryEntryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateDiaryEntryImplToJson(
      this,
    );
  }
}

abstract class _CreateDiaryEntry implements CreateDiaryEntry {
  const factory _CreateDiaryEntry(final String? notes,
          final CreateUpdateDiaryEntryExtraFields extraFields) =
      _$CreateDiaryEntryImpl;

  @override
  String? get notes;
  @override
  CreateUpdateDiaryEntryExtraFields get extraFields;
  @override
  @JsonKey(ignore: true)
  _$$CreateDiaryEntryImplCopyWith<_$CreateDiaryEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
