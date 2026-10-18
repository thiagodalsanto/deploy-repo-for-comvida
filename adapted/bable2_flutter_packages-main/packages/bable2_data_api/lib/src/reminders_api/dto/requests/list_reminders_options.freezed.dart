// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_reminders_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ListRemindersOptions {
  int? get limit => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get offset =>
      throw _privateConstructorUsedError; // Specific to this class
  ReminderCategory? get category => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListRemindersOptionsCopyWith<ListRemindersOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListRemindersOptionsCopyWith<$Res> {
  factory $ListRemindersOptionsCopyWith(ListRemindersOptions value,
          $Res Function(ListRemindersOptions) then) =
      _$ListRemindersOptionsCopyWithImpl<$Res, ListRemindersOptions>;
  @useResult
  $Res call({int? limit, int? page, int? offset, ReminderCategory? category});
}

/// @nodoc
class _$ListRemindersOptionsCopyWithImpl<$Res,
        $Val extends ListRemindersOptions>
    implements $ListRemindersOptionsCopyWith<$Res> {
  _$ListRemindersOptionsCopyWithImpl(this._value, this._then);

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
              as ReminderCategory?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListRemindersOptionsImplCopyWith<$Res>
    implements $ListRemindersOptionsCopyWith<$Res> {
  factory _$$ListRemindersOptionsImplCopyWith(_$ListRemindersOptionsImpl value,
          $Res Function(_$ListRemindersOptionsImpl) then) =
      __$$ListRemindersOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? limit, int? page, int? offset, ReminderCategory? category});
}

/// @nodoc
class __$$ListRemindersOptionsImplCopyWithImpl<$Res>
    extends _$ListRemindersOptionsCopyWithImpl<$Res, _$ListRemindersOptionsImpl>
    implements _$$ListRemindersOptionsImplCopyWith<$Res> {
  __$$ListRemindersOptionsImplCopyWithImpl(_$ListRemindersOptionsImpl _value,
      $Res Function(_$ListRemindersOptionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
    Object? category = freezed,
  }) {
    return _then(_$ListRemindersOptionsImpl(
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
              as ReminderCategory?,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$ListRemindersOptionsImpl implements _ListRemindersOptions {
  const _$ListRemindersOptionsImpl(
      {this.limit, this.page, this.offset, this.category});

  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? offset;
// Specific to this class
  @override
  final ReminderCategory? category;

  @override
  String toString() {
    return 'ListRemindersOptions(limit: $limit, page: $page, offset: $offset, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListRemindersOptionsImpl &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, limit, page, offset, category);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListRemindersOptionsImplCopyWith<_$ListRemindersOptionsImpl>
      get copyWith =>
          __$$ListRemindersOptionsImplCopyWithImpl<_$ListRemindersOptionsImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListRemindersOptionsImplToJson(
      this,
    );
  }
}

abstract class _ListRemindersOptions
    implements ListRemindersOptions, PaginateOptions {
  const factory _ListRemindersOptions(
      {final int? limit,
      final int? page,
      final int? offset,
      final ReminderCategory? category}) = _$ListRemindersOptionsImpl;

  @override
  int? get limit;
  @override
  int? get page;
  @override
  int? get offset;
  @override // Specific to this class
  ReminderCategory? get category;
  @override
  @JsonKey(ignore: true)
  _$$ListRemindersOptionsImplCopyWith<_$ListRemindersOptionsImpl>
      get copyWith => throw _privateConstructorUsedError;
}
