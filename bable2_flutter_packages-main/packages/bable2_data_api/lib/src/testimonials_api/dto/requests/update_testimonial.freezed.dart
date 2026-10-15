// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_testimonial.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$UpdateTestimonial {
  TestimonialType get type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get summary => throw _privateConstructorUsedError;
  String get testimonial => throw _privateConstructorUsedError;
  int? get age => throw _privateConstructorUsedError;
  bool? get removeVideo => throw _privateConstructorUsedError;
  bool? get removeAudio => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateTestimonialCopyWith<UpdateTestimonial> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateTestimonialCopyWith<$Res> {
  factory $UpdateTestimonialCopyWith(
          UpdateTestimonial value, $Res Function(UpdateTestimonial) then) =
      _$UpdateTestimonialCopyWithImpl<$Res, UpdateTestimonial>;
  @useResult
  $Res call(
      {TestimonialType type,
      String name,
      String summary,
      String testimonial,
      int? age,
      bool? removeVideo,
      bool? removeAudio});
}

/// @nodoc
class _$UpdateTestimonialCopyWithImpl<$Res, $Val extends UpdateTestimonial>
    implements $UpdateTestimonialCopyWith<$Res> {
  _$UpdateTestimonialCopyWithImpl(this._value, this._then);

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
    Object? removeVideo = freezed,
    Object? removeAudio = freezed,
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
      removeVideo: freezed == removeVideo
          ? _value.removeVideo
          : removeVideo // ignore: cast_nullable_to_non_nullable
              as bool?,
      removeAudio: freezed == removeAudio
          ? _value.removeAudio
          : removeAudio // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateTestimonialImplCopyWith<$Res>
    implements $UpdateTestimonialCopyWith<$Res> {
  factory _$$UpdateTestimonialImplCopyWith(_$UpdateTestimonialImpl value,
          $Res Function(_$UpdateTestimonialImpl) then) =
      __$$UpdateTestimonialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TestimonialType type,
      String name,
      String summary,
      String testimonial,
      int? age,
      bool? removeVideo,
      bool? removeAudio});
}

/// @nodoc
class __$$UpdateTestimonialImplCopyWithImpl<$Res>
    extends _$UpdateTestimonialCopyWithImpl<$Res, _$UpdateTestimonialImpl>
    implements _$$UpdateTestimonialImplCopyWith<$Res> {
  __$$UpdateTestimonialImplCopyWithImpl(_$UpdateTestimonialImpl _value,
      $Res Function(_$UpdateTestimonialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? name = null,
    Object? summary = null,
    Object? testimonial = null,
    Object? age = freezed,
    Object? removeVideo = freezed,
    Object? removeAudio = freezed,
  }) {
    return _then(_$UpdateTestimonialImpl(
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
      removeVideo: freezed == removeVideo
          ? _value.removeVideo
          : removeVideo // ignore: cast_nullable_to_non_nullable
              as bool?,
      removeAudio: freezed == removeAudio
          ? _value.removeAudio
          : removeAudio // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$UpdateTestimonialImpl implements _UpdateTestimonial {
  const _$UpdateTestimonialImpl(
      {required this.type,
      required this.name,
      required this.summary,
      required this.testimonial,
      this.age,
      this.removeVideo,
      this.removeAudio});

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
  final bool? removeVideo;
  @override
  final bool? removeAudio;

  @override
  String toString() {
    return 'UpdateTestimonial(type: $type, name: $name, summary: $summary, testimonial: $testimonial, age: $age, removeVideo: $removeVideo, removeAudio: $removeAudio)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateTestimonialImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.testimonial, testimonial) ||
                other.testimonial == testimonial) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.removeVideo, removeVideo) ||
                other.removeVideo == removeVideo) &&
            (identical(other.removeAudio, removeAudio) ||
                other.removeAudio == removeAudio));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, type, name, summary, testimonial,
      age, removeVideo, removeAudio);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateTestimonialImplCopyWith<_$UpdateTestimonialImpl> get copyWith =>
      __$$UpdateTestimonialImplCopyWithImpl<_$UpdateTestimonialImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateTestimonialImplToJson(
      this,
    );
  }
}

abstract class _UpdateTestimonial implements UpdateTestimonial {
  const factory _UpdateTestimonial(
      {required final TestimonialType type,
      required final String name,
      required final String summary,
      required final String testimonial,
      final int? age,
      final bool? removeVideo,
      final bool? removeAudio}) = _$UpdateTestimonialImpl;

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
  bool? get removeVideo;
  @override
  bool? get removeAudio;
  @override
  @JsonKey(ignore: true)
  _$$UpdateTestimonialImplCopyWith<_$UpdateTestimonialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
