// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_gallery_entries_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ListGalleryEntriesOptions {
  int? get limit => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get offset =>
      throw _privateConstructorUsedError; // Specific to this class
  String? get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListGalleryEntriesOptionsCopyWith<ListGalleryEntriesOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListGalleryEntriesOptionsCopyWith<$Res> {
  factory $ListGalleryEntriesOptionsCopyWith(ListGalleryEntriesOptions value,
          $Res Function(ListGalleryEntriesOptions) then) =
      _$ListGalleryEntriesOptionsCopyWithImpl<$Res, ListGalleryEntriesOptions>;
  @useResult
  $Res call({int? limit, int? page, int? offset, String? label});
}

/// @nodoc
class _$ListGalleryEntriesOptionsCopyWithImpl<$Res,
        $Val extends ListGalleryEntriesOptions>
    implements $ListGalleryEntriesOptionsCopyWith<$Res> {
  _$ListGalleryEntriesOptionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
    Object? label = freezed,
  }) {
    return _then(_value.copyWith(
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      offset: freezed == offset
          ? _value.offset
          : offset // ignore: cast_nullable_to_non_nullable
              as int?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListGalleryEntriesOptionsImplCopyWith<$Res>
    implements $ListGalleryEntriesOptionsCopyWith<$Res> {
  factory _$$ListGalleryEntriesOptionsImplCopyWith(
          _$ListGalleryEntriesOptionsImpl value,
          $Res Function(_$ListGalleryEntriesOptionsImpl) then) =
      __$$ListGalleryEntriesOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? limit, int? page, int? offset, String? label});
}

/// @nodoc
class __$$ListGalleryEntriesOptionsImplCopyWithImpl<$Res>
    extends _$ListGalleryEntriesOptionsCopyWithImpl<$Res,
        _$ListGalleryEntriesOptionsImpl>
    implements _$$ListGalleryEntriesOptionsImplCopyWith<$Res> {
  __$$ListGalleryEntriesOptionsImplCopyWithImpl(
      _$ListGalleryEntriesOptionsImpl _value,
      $Res Function(_$ListGalleryEntriesOptionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
    Object? label = freezed,
  }) {
    return _then(_$ListGalleryEntriesOptionsImpl(
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      offset: freezed == offset
          ? _value.offset
          : offset // ignore: cast_nullable_to_non_nullable
              as int?,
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
class _$ListGalleryEntriesOptionsImpl implements _ListGalleryEntriesOptions {
  const _$ListGalleryEntriesOptionsImpl(
      {this.limit, this.page, this.offset, this.label});

  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? offset;
// Specific to this class
  @override
  final String? label;

  @override
  String toString() {
    return 'ListGalleryEntriesOptions(limit: $limit, page: $page, offset: $offset, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListGalleryEntriesOptionsImpl &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, limit, page, offset, label);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListGalleryEntriesOptionsImplCopyWith<_$ListGalleryEntriesOptionsImpl>
      get copyWith => __$$ListGalleryEntriesOptionsImplCopyWithImpl<
          _$ListGalleryEntriesOptionsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListGalleryEntriesOptionsImplToJson(
      this,
    );
  }
}

abstract class _ListGalleryEntriesOptions
    implements ListGalleryEntriesOptions, PaginateOptions {
  const factory _ListGalleryEntriesOptions(
      {final int? limit,
      final int? page,
      final int? offset,
      final String? label}) = _$ListGalleryEntriesOptionsImpl;

  @override
  int? get limit;
  @override
  int? get page;
  @override
  int? get offset;
  @override // Specific to this class
  String? get label;
  @override
  @JsonKey(ignore: true)
  _$$ListGalleryEntriesOptionsImplCopyWith<_$ListGalleryEntriesOptionsImpl>
      get copyWith => throw _privateConstructorUsedError;
}
