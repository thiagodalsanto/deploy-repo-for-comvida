// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_goal_motivations_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ListGoalMotivationsOptions {
  int? get limit => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get offset => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListGoalMotivationsOptionsCopyWith<ListGoalMotivationsOptions>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListGoalMotivationsOptionsCopyWith<$Res> {
  factory $ListGoalMotivationsOptionsCopyWith(ListGoalMotivationsOptions value,
          $Res Function(ListGoalMotivationsOptions) then) =
      _$ListGoalMotivationsOptionsCopyWithImpl<$Res,
          ListGoalMotivationsOptions>;
  @useResult
  $Res call({int? limit, int? page, int? offset});
}

/// @nodoc
class _$ListGoalMotivationsOptionsCopyWithImpl<$Res,
        $Val extends ListGoalMotivationsOptions>
    implements $ListGoalMotivationsOptionsCopyWith<$Res> {
  _$ListGoalMotivationsOptionsCopyWithImpl(this._value, this._then);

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
abstract class _$$ListGoalMotivationsOptionsImplCopyWith<$Res>
    implements $ListGoalMotivationsOptionsCopyWith<$Res> {
  factory _$$ListGoalMotivationsOptionsImplCopyWith(
          _$ListGoalMotivationsOptionsImpl value,
          $Res Function(_$ListGoalMotivationsOptionsImpl) then) =
      __$$ListGoalMotivationsOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? limit, int? page, int? offset});
}

/// @nodoc
class __$$ListGoalMotivationsOptionsImplCopyWithImpl<$Res>
    extends _$ListGoalMotivationsOptionsCopyWithImpl<$Res,
        _$ListGoalMotivationsOptionsImpl>
    implements _$$ListGoalMotivationsOptionsImplCopyWith<$Res> {
  __$$ListGoalMotivationsOptionsImplCopyWithImpl(
      _$ListGoalMotivationsOptionsImpl _value,
      $Res Function(_$ListGoalMotivationsOptionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
  }) {
    return _then(_$ListGoalMotivationsOptionsImpl(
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
class _$ListGoalMotivationsOptionsImpl implements _ListGoalMotivationsOptions {
  const _$ListGoalMotivationsOptionsImpl({this.limit, this.page, this.offset});

  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? offset;

  @override
  String toString() {
    return 'ListGoalMotivationsOptions(limit: $limit, page: $page, offset: $offset)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListGoalMotivationsOptionsImpl &&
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
  _$$ListGoalMotivationsOptionsImplCopyWith<_$ListGoalMotivationsOptionsImpl>
      get copyWith => __$$ListGoalMotivationsOptionsImplCopyWithImpl<
          _$ListGoalMotivationsOptionsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListGoalMotivationsOptionsImplToJson(
      this,
    );
  }
}

abstract class _ListGoalMotivationsOptions
    implements ListGoalMotivationsOptions, PaginateOptions {
  const factory _ListGoalMotivationsOptions(
      {final int? limit,
      final int? page,
      final int? offset}) = _$ListGoalMotivationsOptionsImpl;

  @override
  int? get limit;
  @override
  int? get page;
  @override
  int? get offset;
  @override
  @JsonKey(ignore: true)
  _$$ListGoalMotivationsOptionsImplCopyWith<_$ListGoalMotivationsOptionsImpl>
      get copyWith => throw _privateConstructorUsedError;
}
