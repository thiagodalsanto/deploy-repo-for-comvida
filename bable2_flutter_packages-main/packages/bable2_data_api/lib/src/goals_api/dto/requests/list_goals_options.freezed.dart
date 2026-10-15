// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_goals_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ListGoalsOptions {
  int? get limit => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get offset =>
      throw _privateConstructorUsedError; // Specific to this class
  bool? get onlyAchieved => throw _privateConstructorUsedError;
  DateTime? get startDate => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListGoalsOptionsCopyWith<ListGoalsOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListGoalsOptionsCopyWith<$Res> {
  factory $ListGoalsOptionsCopyWith(
          ListGoalsOptions value, $Res Function(ListGoalsOptions) then) =
      _$ListGoalsOptionsCopyWithImpl<$Res, ListGoalsOptions>;
  @useResult
  $Res call(
      {int? limit,
      int? page,
      int? offset,
      bool? onlyAchieved,
      DateTime? startDate,
      DateTime? endDate});
}

/// @nodoc
class _$ListGoalsOptionsCopyWithImpl<$Res, $Val extends ListGoalsOptions>
    implements $ListGoalsOptionsCopyWith<$Res> {
  _$ListGoalsOptionsCopyWithImpl(this._value, this._then);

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
    Object? onlyAchieved = freezed,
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
      onlyAchieved: freezed == onlyAchieved
          ? _value.onlyAchieved
          : onlyAchieved // ignore: cast_nullable_to_non_nullable
              as bool?,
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
abstract class _$$ListGoalsOptionsImplCopyWith<$Res>
    implements $ListGoalsOptionsCopyWith<$Res> {
  factory _$$ListGoalsOptionsImplCopyWith(_$ListGoalsOptionsImpl value,
          $Res Function(_$ListGoalsOptionsImpl) then) =
      __$$ListGoalsOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? limit,
      int? page,
      int? offset,
      bool? onlyAchieved,
      DateTime? startDate,
      DateTime? endDate});
}

/// @nodoc
class __$$ListGoalsOptionsImplCopyWithImpl<$Res>
    extends _$ListGoalsOptionsCopyWithImpl<$Res, _$ListGoalsOptionsImpl>
    implements _$$ListGoalsOptionsImplCopyWith<$Res> {
  __$$ListGoalsOptionsImplCopyWithImpl(_$ListGoalsOptionsImpl _value,
      $Res Function(_$ListGoalsOptionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
    Object? onlyAchieved = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(_$ListGoalsOptionsImpl(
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
      onlyAchieved: freezed == onlyAchieved
          ? _value.onlyAchieved
          : onlyAchieved // ignore: cast_nullable_to_non_nullable
              as bool?,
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
class _$ListGoalsOptionsImpl implements _ListGoalsOptions {
  const _$ListGoalsOptionsImpl(
      {this.limit,
      this.page,
      this.offset,
      this.onlyAchieved,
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
  final bool? onlyAchieved;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;

  @override
  String toString() {
    return 'ListGoalsOptions(limit: $limit, page: $page, offset: $offset, onlyAchieved: $onlyAchieved, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListGoalsOptionsImpl &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.onlyAchieved, onlyAchieved) ||
                other.onlyAchieved == onlyAchieved) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, limit, page, offset, onlyAchieved, startDate, endDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListGoalsOptionsImplCopyWith<_$ListGoalsOptionsImpl> get copyWith =>
      __$$ListGoalsOptionsImplCopyWithImpl<_$ListGoalsOptionsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListGoalsOptionsImplToJson(
      this,
    );
  }
}

abstract class _ListGoalsOptions implements ListGoalsOptions, PaginateOptions {
  const factory _ListGoalsOptions(
      {final int? limit,
      final int? page,
      final int? offset,
      final bool? onlyAchieved,
      final DateTime? startDate,
      final DateTime? endDate}) = _$ListGoalsOptionsImpl;

  @override
  int? get limit;
  @override
  int? get page;
  @override
  int? get offset;
  @override // Specific to this class
  bool? get onlyAchieved;
  @override
  DateTime? get startDate;
  @override
  DateTime? get endDate;
  @override
  @JsonKey(ignore: true)
  _$$ListGoalsOptionsImplCopyWith<_$ListGoalsOptionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
