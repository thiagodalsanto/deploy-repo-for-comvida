// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_glossary_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ListGlossaryOptions {
  int? get limit => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get offset =>
      throw _privateConstructorUsedError; // Specific to this class
  String? get term => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListGlossaryOptionsCopyWith<ListGlossaryOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListGlossaryOptionsCopyWith<$Res> {
  factory $ListGlossaryOptionsCopyWith(
          ListGlossaryOptions value, $Res Function(ListGlossaryOptions) then) =
      _$ListGlossaryOptionsCopyWithImpl<$Res, ListGlossaryOptions>;
  @useResult
  $Res call({int? limit, int? page, int? offset, String? term});
}

/// @nodoc
class _$ListGlossaryOptionsCopyWithImpl<$Res, $Val extends ListGlossaryOptions>
    implements $ListGlossaryOptionsCopyWith<$Res> {
  _$ListGlossaryOptionsCopyWithImpl(this._value, this._then);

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
    Object? term = freezed,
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
      term: freezed == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListGlossaryOptionsImplCopyWith<$Res>
    implements $ListGlossaryOptionsCopyWith<$Res> {
  factory _$$ListGlossaryOptionsImplCopyWith(_$ListGlossaryOptionsImpl value,
          $Res Function(_$ListGlossaryOptionsImpl) then) =
      __$$ListGlossaryOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? limit, int? page, int? offset, String? term});
}

/// @nodoc
class __$$ListGlossaryOptionsImplCopyWithImpl<$Res>
    extends _$ListGlossaryOptionsCopyWithImpl<$Res, _$ListGlossaryOptionsImpl>
    implements _$$ListGlossaryOptionsImplCopyWith<$Res> {
  __$$ListGlossaryOptionsImplCopyWithImpl(_$ListGlossaryOptionsImpl _value,
      $Res Function(_$ListGlossaryOptionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
    Object? term = freezed,
  }) {
    return _then(_$ListGlossaryOptionsImpl(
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
      term: freezed == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$ListGlossaryOptionsImpl implements _ListGlossaryOptions {
  const _$ListGlossaryOptionsImpl(
      {this.limit, this.page, this.offset, this.term});

  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? offset;
// Specific to this class
  @override
  final String? term;

  @override
  String toString() {
    return 'ListGlossaryOptions(limit: $limit, page: $page, offset: $offset, term: $term)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListGlossaryOptionsImpl &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.term, term) || other.term == term));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, limit, page, offset, term);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListGlossaryOptionsImplCopyWith<_$ListGlossaryOptionsImpl> get copyWith =>
      __$$ListGlossaryOptionsImplCopyWithImpl<_$ListGlossaryOptionsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListGlossaryOptionsImplToJson(
      this,
    );
  }
}

abstract class _ListGlossaryOptions
    implements ListGlossaryOptions, PaginateOptions {
  const factory _ListGlossaryOptions(
      {final int? limit,
      final int? page,
      final int? offset,
      final String? term}) = _$ListGlossaryOptionsImpl;

  @override
  int? get limit;
  @override
  int? get page;
  @override
  int? get offset;
  @override // Specific to this class
  String? get term;
  @override
  @JsonKey(ignore: true)
  _$$ListGlossaryOptionsImplCopyWith<_$ListGlossaryOptionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
