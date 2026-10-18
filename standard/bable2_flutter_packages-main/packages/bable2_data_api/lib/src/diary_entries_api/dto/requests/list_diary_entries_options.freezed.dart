// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_diary_entries_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ListDiaryEntriesOptions {
  int? get limit => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get offset =>
      throw _privateConstructorUsedError; // Specific to this class
  DiaryEntryCategory? get category => throw _privateConstructorUsedError;
  DateTime? get startDate => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListDiaryEntriesOptionsCopyWith<ListDiaryEntriesOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListDiaryEntriesOptionsCopyWith<$Res> {
  factory $ListDiaryEntriesOptionsCopyWith(ListDiaryEntriesOptions value,
          $Res Function(ListDiaryEntriesOptions) then) =
      _$ListDiaryEntriesOptionsCopyWithImpl<$Res, ListDiaryEntriesOptions>;
  @useResult
  $Res call(
      {int? limit,
      int? page,
      int? offset,
      DiaryEntryCategory? category,
      DateTime? startDate,
      DateTime? endDate});
}

/// @nodoc
class _$ListDiaryEntriesOptionsCopyWithImpl<$Res,
        $Val extends ListDiaryEntriesOptions>
    implements $ListDiaryEntriesOptionsCopyWith<$Res> {
  _$ListDiaryEntriesOptionsCopyWithImpl(this._value, this._then);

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
    Object? category = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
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
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as DiaryEntryCategory?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListDiaryEntriesOptionsImplCopyWith<$Res>
    implements $ListDiaryEntriesOptionsCopyWith<$Res> {
  factory _$$ListDiaryEntriesOptionsImplCopyWith(
          _$ListDiaryEntriesOptionsImpl value,
          $Res Function(_$ListDiaryEntriesOptionsImpl) then) =
      __$$ListDiaryEntriesOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? limit,
      int? page,
      int? offset,
      DiaryEntryCategory? category,
      DateTime? startDate,
      DateTime? endDate});
}

/// @nodoc
class __$$ListDiaryEntriesOptionsImplCopyWithImpl<$Res>
    extends _$ListDiaryEntriesOptionsCopyWithImpl<$Res,
        _$ListDiaryEntriesOptionsImpl>
    implements _$$ListDiaryEntriesOptionsImplCopyWith<$Res> {
  __$$ListDiaryEntriesOptionsImplCopyWithImpl(
      _$ListDiaryEntriesOptionsImpl _value,
      $Res Function(_$ListDiaryEntriesOptionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
    Object? category = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(_$ListDiaryEntriesOptionsImpl(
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
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as DiaryEntryCategory?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$ListDiaryEntriesOptionsImpl implements _ListDiaryEntriesOptions {
  const _$ListDiaryEntriesOptionsImpl(
      {this.limit,
      this.page,
      this.offset,
      this.category,
      this.startDate,
      this.endDate});

  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? offset;
// Specific to this class
  @override
  final DiaryEntryCategory? category;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;

  @override
  String toString() {
    return 'ListDiaryEntriesOptions(limit: $limit, page: $page, offset: $offset, category: $category, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListDiaryEntriesOptionsImpl &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, limit, page, offset, category, startDate, endDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListDiaryEntriesOptionsImplCopyWith<_$ListDiaryEntriesOptionsImpl>
      get copyWith => __$$ListDiaryEntriesOptionsImplCopyWithImpl<
          _$ListDiaryEntriesOptionsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListDiaryEntriesOptionsImplToJson(
      this,
    );
  }
}

abstract class _ListDiaryEntriesOptions
    implements ListDiaryEntriesOptions, PaginateOptions {
  const factory _ListDiaryEntriesOptions(
      {final int? limit,
      final int? page,
      final int? offset,
      final DiaryEntryCategory? category,
      final DateTime? startDate,
      final DateTime? endDate}) = _$ListDiaryEntriesOptionsImpl;

  @override
  int? get limit;
  @override
  int? get page;
  @override
  int? get offset;
  @override // Specific to this class
  DiaryEntryCategory? get category;
  @override
  DateTime? get startDate;
  @override
  DateTime? get endDate;
  @override
  @JsonKey(ignore: true)
  _$$ListDiaryEntriesOptionsImplCopyWith<_$ListDiaryEntriesOptionsImpl>
      get copyWith => throw _privateConstructorUsedError;
}
