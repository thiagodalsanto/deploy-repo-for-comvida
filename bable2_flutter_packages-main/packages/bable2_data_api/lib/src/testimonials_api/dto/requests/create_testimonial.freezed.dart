// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_testimonial.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CreateTestimonial {
  TestimonialType get type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get summary => throw _privateConstructorUsedError;
  String get testimonial => throw _privateConstructorUsedError;
  int? get age => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateTestimonialCopyWith<CreateTestimonial> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateTestimonialCopyWith<$Res> {
  factory $CreateTestimonialCopyWith(
          CreateTestimonial value, $Res Function(CreateTestimonial) then) =
      _$CreateTestimonialCopyWithImpl<$Res, CreateTestimonial>;
  @useResult
  $Res call(
      {TestimonialType type,
      String name,
      String summary,
      String testimonial,
      int? age});
}

/// @nodoc
class _$CreateTestimonialCopyWithImpl<$Res, $Val extends CreateTestimonial>
    implements $CreateTestimonialCopyWith<$Res> {
  _$CreateTestimonialCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? name = null,
    Object? summary = null,
    Object? testimonial = null,
    Object? age = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TestimonialType,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      testimonial: null == testimonial
          ? _value.testimonial
          : testimonial // ignore: cast_nullable_to_non_nullable
              as String,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateTestimonialImplCopyWith<$Res>
    implements $CreateTestimonialCopyWith<$Res> {
  factory _$$CreateTestimonialImplCopyWith(_$CreateTestimonialImpl value,
          $Res Function(_$CreateTestimonialImpl) then) =
      __$$CreateTestimonialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TestimonialType type,
      String name,
      String summary,
      String testimonial,
      int? age});
}

/// @nodoc
class __$$CreateTestimonialImplCopyWithImpl<$Res>
    extends _$CreateTestimonialCopyWithImpl<$Res, _$CreateTestimonialImpl>
    implements _$$CreateTestimonialImplCopyWith<$Res> {
  __$$CreateTestimonialImplCopyWithImpl(_$CreateTestimonialImpl _value,
      $Res Function(_$CreateTestimonialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? name = null,
    Object? summary = null,
    Object? testimonial = null,
    Object? age = freezed,
  }) {
    return _then(_$CreateTestimonialImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TestimonialType,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      testimonial: null == testimonial
          ? _value.testimonial
          : testimonial // ignore: cast_nullable_to_non_nullable
              as String,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$CreateTestimonialImpl implements _CreateTestimonial {
  const _$CreateTestimonialImpl(
      {required this.type,
      required this.name,
      required this.summary,
      required this.testimonial,
      this.age});

  @override
  final TestimonialType type;
  @override
  final String name;
  @override
  final String summary;
  @override
  final String testimonial;
  @override
  final int? age;

  @override
  String toString() {
    return 'CreateTestimonial(type: $type, name: $name, summary: $summary, testimonial: $testimonial, age: $age)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateTestimonialImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.testimonial, testimonial) ||
                other.testimonial == testimonial) &&
            (identical(other.age, age) || other.age == age));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, type, name, summary, testimonial, age);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateTestimonialImplCopyWith<_$CreateTestimonialImpl> get copyWith =>
      __$$CreateTestimonialImplCopyWithImpl<_$CreateTestimonialImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateTestimonialImplToJson(
      this,
    );
  }
}

abstract class _CreateTestimonial implements CreateTestimonial {
  const factory _CreateTestimonial(
      {required final TestimonialType type,
      required final String name,
      required final String summary,
      required final String testimonial,
      final int? age}) = _$CreateTestimonialImpl;

  @override
  TestimonialType get type;
  @override
  String get name;
  @override
  String get summary;
  @override
  String get testimonial;
  @override
  int? get age;
  @override
  @JsonKey(ignore: true)
  _$$CreateTestimonialImplCopyWith<_$CreateTestimonialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
