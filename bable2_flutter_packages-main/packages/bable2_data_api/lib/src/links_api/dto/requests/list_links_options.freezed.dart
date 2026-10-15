// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_links_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ListLinksOptions {
  int? get limit => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get offset => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListLinksOptionsCopyWith<ListLinksOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListLinksOptionsCopyWith<$Res> {
  factory $ListLinksOptionsCopyWith(
          ListLinksOptions value, $Res Function(ListLinksOptions) then) =
      _$ListLinksOptionsCopyWithImpl<$Res, ListLinksOptions>;
  @useResult
  $Res call({int? limit, int? page, int? offset});
}

/// @nodoc
class _$ListLinksOptionsCopyWithImpl<$Res, $Val extends ListLinksOptions>
    implements $ListLinksOptionsCopyWith<$Res> {
  _$ListLinksOptionsCopyWithImpl(this._value, this._then);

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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListLinksOptionsImplCopyWith<$Res>
    implements $ListLinksOptionsCopyWith<$Res> {
  factory _$$ListLinksOptionsImplCopyWith(_$ListLinksOptionsImpl value,
          $Res Function(_$ListLinksOptionsImpl) then) =
      __$$ListLinksOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? limit, int? page, int? offset});
}

/// @nodoc
class __$$ListLinksOptionsImplCopyWithImpl<$Res>
    extends _$ListLinksOptionsCopyWithImpl<$Res, _$ListLinksOptionsImpl>
    implements _$$ListLinksOptionsImplCopyWith<$Res> {
  __$$ListLinksOptionsImplCopyWithImpl(_$ListLinksOptionsImpl _value,
      $Res Function(_$ListLinksOptionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
  }) {
    return _then(_$ListLinksOptionsImpl(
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
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$ListLinksOptionsImpl implements _ListLinksOptions {
  const _$ListLinksOptionsImpl({this.limit, this.page, this.offset});

  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? offset;

  @override
  String toString() {
    return 'ListLinksOptions(limit: $limit, page: $page, offset: $offset)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListLinksOptionsImpl &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.offset, offset) || other.offset == offset));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, limit, page, offset);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListLinksOptionsImplCopyWith<_$ListLinksOptionsImpl> get copyWith =>
      __$$ListLinksOptionsImplCopyWithImpl<_$ListLinksOptionsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListLinksOptionsImplToJson(
      this,
    );
  }
}

abstract class _ListLinksOptions implements ListLinksOptions, PaginateOptions {
  const factory _ListLinksOptions(
      {final int? limit,
      final int? page,
      final int? offset}) = _$ListLinksOptionsImpl;

  @override
  int? get limit;
  @override
  int? get page;
  @override
  int? get offset;
  @override
  @JsonKey(ignore: true)
  _$$ListLinksOptionsImplCopyWith<_$ListLinksOptionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
