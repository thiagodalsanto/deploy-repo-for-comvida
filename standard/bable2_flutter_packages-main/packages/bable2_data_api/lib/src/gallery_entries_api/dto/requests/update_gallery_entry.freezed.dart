// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_gallery_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$UpdateGalleryEntry {
  String? get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateGalleryEntryCopyWith<UpdateGalleryEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateGalleryEntryCopyWith<$Res> {
  factory $UpdateGalleryEntryCopyWith(
          UpdateGalleryEntry value, $Res Function(UpdateGalleryEntry) then) =
      _$UpdateGalleryEntryCopyWithImpl<$Res, UpdateGalleryEntry>;
  @useResult
  $Res call({String? label});
}

/// @nodoc
class _$UpdateGalleryEntryCopyWithImpl<$Res, $Val extends UpdateGalleryEntry>
    implements $UpdateGalleryEntryCopyWith<$Res> {
  _$UpdateGalleryEntryCopyWithImpl(this._value, this._then);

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
abstract class _$$UpdateGalleryEntryImplCopyWith<$Res>
    implements $UpdateGalleryEntryCopyWith<$Res> {
  factory _$$UpdateGalleryEntryImplCopyWith(_$UpdateGalleryEntryImpl value,
          $Res Function(_$UpdateGalleryEntryImpl) then) =
      __$$UpdateGalleryEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? label});
}

/// @nodoc
class __$$UpdateGalleryEntryImplCopyWithImpl<$Res>
    extends _$UpdateGalleryEntryCopyWithImpl<$Res, _$UpdateGalleryEntryImpl>
    implements _$$UpdateGalleryEntryImplCopyWith<$Res> {
  __$$UpdateGalleryEntryImplCopyWithImpl(_$UpdateGalleryEntryImpl _value,
      $Res Function(_$UpdateGalleryEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = freezed,
  }) {
    return _then(_$UpdateGalleryEntryImpl(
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
class _$UpdateGalleryEntryImpl implements _UpdateGalleryEntry {
  const _$UpdateGalleryEntryImpl({this.label});

  @override
  final String? label;

  @override
  String toString() {
    return 'UpdateGalleryEntry(label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateGalleryEntryImpl &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, label);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateGalleryEntryImplCopyWith<_$UpdateGalleryEntryImpl> get copyWith =>
      __$$UpdateGalleryEntryImplCopyWithImpl<_$UpdateGalleryEntryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateGalleryEntryImplToJson(
      this,
    );
  }
}

abstract class _UpdateGalleryEntry implements UpdateGalleryEntry {
  const factory _UpdateGalleryEntry({final String? label}) =
      _$UpdateGalleryEntryImpl;

  @override
  String? get label;
  @override
  @JsonKey(ignore: true)
  _$$UpdateGalleryEntryImplCopyWith<_$UpdateGalleryEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
