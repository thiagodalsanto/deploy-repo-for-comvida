// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginate_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

PaginateResult<T> _$PaginateResultFromJson<T>(
    Map<String, dynamic> json, T Function(Object?) fromJsonT) {
  return _PaginateResult<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$PaginateResult<T> {
  List<T> get docs => throw _privateConstructorUsedError;
  int get totalDocs => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  bool get hasPrevPage => throw _privateConstructorUsedError;
  bool get hasNextPage => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;
  int get offset => throw _privateConstructorUsedError;
  int get pagingCounter => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get prevPage => throw _privateConstructorUsedError;
  int? get nextPage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PaginateResultCopyWith<T, PaginateResult<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginateResultCopyWith<T, $Res> {
  factory $PaginateResultCopyWith(
          PaginateResult<T> value, $Res Function(PaginateResult<T>) then) =
      _$PaginateResultCopyWithImpl<T, $Res, PaginateResult<T>>;
  @useResult
  $Res call(
      {List<T> docs,
      int totalDocs,
      int limit,
      bool hasPrevPage,
      bool hasNextPage,
      int totalPages,
      int offset,
      int pagingCounter,
      int? page,
      int? prevPage,
      int? nextPage});
}

/// @nodoc
class _$PaginateResultCopyWithImpl<T, $Res, $Val extends PaginateResult<T>>
    implements $PaginateResultCopyWith<T, $Res> {
  _$PaginateResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docs = null,
    Object? totalDocs = null,
    Object? limit = null,
    Object? hasPrevPage = null,
    Object? hasNextPage = null,
    Object? totalPages = null,
    Object? offset = null,
    Object? pagingCounter = null,
    Object? page = freezed,
    Object? prevPage = freezed,
    Object? nextPage = freezed,
  }) {
    return _then(_value.copyWith(
      docs: null == docs
          ? _value.docs
          : docs // ignore: cast_nullable_to_non_nullable
              as List<T>,
      totalDocs: null == totalDocs
          ? _value.totalDocs
          : totalDocs // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      hasPrevPage: null == hasPrevPage
          ? _value.hasPrevPage
          : hasPrevPage // ignore: cast_nullable_to_non_nullable
              as bool,
      hasNextPage: null == hasNextPage
          ? _value.hasNextPage
          : hasNextPage // ignore: cast_nullable_to_non_nullable
              as bool,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      offset: null == offset
          ? _value.offset
          : offset // ignore: cast_nullable_to_non_nullable
              as int,
      pagingCounter: null == pagingCounter
          ? _value.pagingCounter
          : pagingCounter // ignore: cast_nullable_to_non_nullable
              as int,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      prevPage: freezed == prevPage
          ? _value.prevPage
          : prevPage // ignore: cast_nullable_to_non_nullable
              as int?,
      nextPage: freezed == nextPage
          ? _value.nextPage
          : nextPage // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaginateResultImplCopyWith<T, $Res>
    implements $PaginateResultCopyWith<T, $Res> {
  factory _$$PaginateResultImplCopyWith(_$PaginateResultImpl<T> value,
          $Res Function(_$PaginateResultImpl<T>) then) =
      __$$PaginateResultImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call(
      {List<T> docs,
      int totalDocs,
      int limit,
      bool hasPrevPage,
      bool hasNextPage,
      int totalPages,
      int offset,
      int pagingCounter,
      int? page,
      int? prevPage,
      int? nextPage});
}

/// @nodoc
class __$$PaginateResultImplCopyWithImpl<T, $Res>
    extends _$PaginateResultCopyWithImpl<T, $Res, _$PaginateResultImpl<T>>
    implements _$$PaginateResultImplCopyWith<T, $Res> {
  __$$PaginateResultImplCopyWithImpl(_$PaginateResultImpl<T> _value,
      $Res Function(_$PaginateResultImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docs = null,
    Object? totalDocs = null,
    Object? limit = null,
    Object? hasPrevPage = null,
    Object? hasNextPage = null,
    Object? totalPages = null,
    Object? offset = null,
    Object? pagingCounter = null,
    Object? page = freezed,
    Object? prevPage = freezed,
    Object? nextPage = freezed,
  }) {
    return _then(_$PaginateResultImpl<T>(
      docs: null == docs
          ? _value._docs
          : docs // ignore: cast_nullable_to_non_nullable
              as List<T>,
      totalDocs: null == totalDocs
          ? _value.totalDocs
          : totalDocs // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      hasPrevPage: null == hasPrevPage
          ? _value.hasPrevPage
          : hasPrevPage // ignore: cast_nullable_to_non_nullable
              as bool,
      hasNextPage: null == hasNextPage
          ? _value.hasNextPage
          : hasNextPage // ignore: cast_nullable_to_non_nullable
              as bool,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      offset: null == offset
          ? _value.offset
          : offset // ignore: cast_nullable_to_non_nullable
              as int,
      pagingCounter: null == pagingCounter
          ? _value.pagingCounter
          : pagingCounter // ignore: cast_nullable_to_non_nullable
              as int,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      prevPage: freezed == prevPage
          ? _value.prevPage
          : prevPage // ignore: cast_nullable_to_non_nullable
              as int?,
      nextPage: freezed == nextPage
          ? _value.nextPage
          : nextPage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
    explicitToJson: true,
    genericArgumentFactories: true)
class _$PaginateResultImpl<T> implements _PaginateResult<T> {
  const _$PaginateResultImpl(
      {required final List<T> docs,
      required this.totalDocs,
      required this.limit,
      required this.hasPrevPage,
      required this.hasNextPage,
      required this.totalPages,
      required this.offset,
      required this.pagingCounter,
      this.page,
      this.prevPage,
      this.nextPage})
      : _docs = docs;

  factory _$PaginateResultImpl.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$$PaginateResultImplFromJson(json, fromJsonT);

  final List<T> _docs;
  @override
  List<T> get docs {
    if (_docs is EqualUnmodifiableListView) return _docs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_docs);
  }

  @override
  final int totalDocs;
  @override
  final int limit;
  @override
  final bool hasPrevPage;
  @override
  final bool hasNextPage;
  @override
  final int totalPages;
  @override
  final int offset;
  @override
  final int pagingCounter;
  @override
  final int? page;
  @override
  final int? prevPage;
  @override
  final int? nextPage;

  @override
  String toString() {
    return 'PaginateResult<$T>(docs: $docs, totalDocs: $totalDocs, limit: $limit, hasPrevPage: $hasPrevPage, hasNextPage: $hasNextPage, totalPages: $totalPages, offset: $offset, pagingCounter: $pagingCounter, page: $page, prevPage: $prevPage, nextPage: $nextPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginateResultImpl<T> &&
            const DeepCollectionEquality().equals(other._docs, _docs) &&
            (identical(other.totalDocs, totalDocs) ||
                other.totalDocs == totalDocs) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.hasPrevPage, hasPrevPage) ||
                other.hasPrevPage == hasPrevPage) &&
            (identical(other.hasNextPage, hasNextPage) ||
                other.hasNextPage == hasNextPage) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.pagingCounter, pagingCounter) ||
                other.pagingCounter == pagingCounter) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.prevPage, prevPage) ||
                other.prevPage == prevPage) &&
            (identical(other.nextPage, nextPage) ||
                other.nextPage == nextPage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_docs),
      totalDocs,
      limit,
      hasPrevPage,
      hasNextPage,
      totalPages,
      offset,
      pagingCounter,
      page,
      prevPage,
      nextPage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginateResultImplCopyWith<T, _$PaginateResultImpl<T>> get copyWith =>
      __$$PaginateResultImplCopyWithImpl<T, _$PaginateResultImpl<T>>(
          this, _$identity);
}

abstract class _PaginateResult<T> implements PaginateResult<T> {
  const factory _PaginateResult(
      {required final List<T> docs,
      required final int totalDocs,
      required final int limit,
      required final bool hasPrevPage,
      required final bool hasNextPage,
      required final int totalPages,
      required final int offset,
      required final int pagingCounter,
      final int? page,
      final int? prevPage,
      final int? nextPage}) = _$PaginateResultImpl<T>;

  factory _PaginateResult.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =
      _$PaginateResultImpl<T>.fromJson;

  @override
  List<T> get docs;
  @override
  int get totalDocs;
  @override
  int get limit;
  @override
  bool get hasPrevPage;
  @override
  bool get hasNextPage;
  @override
  int get totalPages;
  @override
  int get offset;
  @override
  int get pagingCounter;
  @override
  int? get page;
  @override
  int? get prevPage;
  @override
  int? get nextPage;
  @override
  @JsonKey(ignore: true)
  _$$PaginateResultImplCopyWith<T, _$PaginateResultImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
