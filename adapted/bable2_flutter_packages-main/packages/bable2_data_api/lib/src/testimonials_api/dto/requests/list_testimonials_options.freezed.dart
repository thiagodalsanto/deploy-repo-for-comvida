// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_testimonials_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ListTestimonialsOptions {
// Specific to this class
  TestimonialType? get type =>
      throw _privateConstructorUsedError; // Pagination parameters
  int? get limit => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get offset => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListTestimonialsOptionsCopyWith<ListTestimonialsOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListTestimonialsOptionsCopyWith<$Res> {
  factory $ListTestimonialsOptionsCopyWith(ListTestimonialsOptions value,
          $Res Function(ListTestimonialsOptions) then) =
      _$ListTestimonialsOptionsCopyWithImpl<$Res, ListTestimonialsOptions>;
  @useResult
  $Res call({TestimonialType? type, int? limit, int? page, int? offset});
}

/// @nodoc
class _$ListTestimonialsOptionsCopyWithImpl<$Res,
        $Val extends ListTestimonialsOptions>
    implements $ListTestimonialsOptionsCopyWith<$Res> {
  _$ListTestimonialsOptionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
  }) {
    return _then(_value.copyWith(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TestimonialType?,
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
abstract class _$$ListTestimonialsOptionsImplCopyWith<$Res>
    implements $ListTestimonialsOptionsCopyWith<$Res> {
  factory _$$ListTestimonialsOptionsImplCopyWith(
          _$ListTestimonialsOptionsImpl value,
          $Res Function(_$ListTestimonialsOptionsImpl) then) =
      __$$ListTestimonialsOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({TestimonialType? type, int? limit, int? page, int? offset});
}

/// @nodoc
class __$$ListTestimonialsOptionsImplCopyWithImpl<$Res>
    extends _$ListTestimonialsOptionsCopyWithImpl<$Res,
        _$ListTestimonialsOptionsImpl>
    implements _$$ListTestimonialsOptionsImplCopyWith<$Res> {
  __$$ListTestimonialsOptionsImplCopyWithImpl(
      _$ListTestimonialsOptionsImpl _value,
      $Res Function(_$ListTestimonialsOptionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? limit = freezed,
    Object? page = freezed,
    Object? offset = freezed,
  }) {
    return _then(_$ListTestimonialsOptionsImpl(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TestimonialType?,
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
class _$ListTestimonialsOptionsImpl implements _ListTestimonialsOptions {
  const _$ListTestimonialsOptionsImpl(
      {this.type, this.limit, this.page, this.offset});

// Specific to this class
  @override
  final TestimonialType? type;
// Pagination parameters
  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? offset;

  @override
  String toString() {
    return 'ListTestimonialsOptions(type: $type, limit: $limit, page: $page, offset: $offset)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListTestimonialsOptionsImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.offset, offset) || other.offset == offset));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, type, limit, page, offset);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListTestimonialsOptionsImplCopyWith<_$ListTestimonialsOptionsImpl>
      get copyWith => __$$ListTestimonialsOptionsImplCopyWithImpl<
          _$ListTestimonialsOptionsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListTestimonialsOptionsImplToJson(
      this,
    );
  }
}

abstract class _ListTestimonialsOptions
    implements ListTestimonialsOptions, PaginateOptions {
  const factory _ListTestimonialsOptions(
      {final TestimonialType? type,
      final int? limit,
      final int? page,
      final int? offset}) = _$ListTestimonialsOptionsImpl;

  @override // Specific to this class
  TestimonialType? get type;
  @override // Pagination parameters
  int? get limit;
  @override
  int? get page;
  @override
  int? get offset;
  @override
  @JsonKey(ignore: true)
  _$$ListTestimonialsOptionsImplCopyWith<_$ListTestimonialsOptionsImpl>
      get copyWith => throw _privateConstructorUsedError;
}
