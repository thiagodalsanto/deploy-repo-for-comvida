// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_gallery_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CreateGalleryEntry {
  String? get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateGalleryEntryCopyWith<CreateGalleryEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateGalleryEntryCopyWith<$Res> {
  factory $CreateGalleryEntryCopyWith(
          CreateGalleryEntry value, $Res Function(CreateGalleryEntry) then) =
      _$CreateGalleryEntryCopyWithImpl<$Res, CreateGalleryEntry>;
  @useResult
  $Res call({String? label});
}

/// @nodoc
class _$CreateGalleryEntryCopyWithImpl<$Res, $Val extends CreateGalleryEntry>
    implements $CreateGalleryEntryCopyWith<$Res> {
  _$CreateGalleryEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = freezed,
  }) {
    return _then(_value.copyWith(
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateGalleryEntryImplCopyWith<$Res>
    implements $CreateGalleryEntryCopyWith<$Res> {
  factory _$$CreateGalleryEntryImplCopyWith(_$CreateGalleryEntryImpl value,
          $Res Function(_$CreateGalleryEntryImpl) then) =
      __$$CreateGalleryEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? label});
}

/// @nodoc
class __$$CreateGalleryEntryImplCopyWithImpl<$Res>
    extends _$CreateGalleryEntryCopyWithImpl<$Res, _$CreateGalleryEntryImpl>
    implements _$$CreateGalleryEntryImplCopyWith<$Res> {
  __$$CreateGalleryEntryImplCopyWithImpl(_$CreateGalleryEntryImpl _value,
      $Res Function(_$CreateGalleryEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = freezed,
  }) {
    return _then(_$CreateGalleryEntryImpl(
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$CreateGalleryEntryImpl implements _CreateGalleryEntry {
  const _$CreateGalleryEntryImpl({this.label});

  @override
  final String? label;

  @override
  String toString() {
    return 'CreateGalleryEntry(label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateGalleryEntryImpl &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, label);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateGalleryEntryImplCopyWith<_$CreateGalleryEntryImpl> get copyWith =>
      __$$CreateGalleryEntryImplCopyWithImpl<_$CreateGalleryEntryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateGalleryEntryImplToJson(
      this,
    );
  }
}

abstract class _CreateGalleryEntry implements CreateGalleryEntry {
  const factory _CreateGalleryEntry({final String? label}) =
      _$CreateGalleryEntryImpl;

  @override
  String? get label;
  @override
  @JsonKey(ignore: true)
  _$$CreateGalleryEntryImplCopyWith<_$CreateGalleryEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
