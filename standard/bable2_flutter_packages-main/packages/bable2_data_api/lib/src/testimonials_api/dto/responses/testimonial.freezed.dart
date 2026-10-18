// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'testimonial.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

Testimonial _$TestimonialFromJson(Map<String, dynamic> json) {
  return _Testimonial.fromJson(json);
}

/// @nodoc
mixin _$Testimonial {
  String get id => throw _privateConstructorUsedError;
  TestimonialType get type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get summary => throw _privateConstructorUsedError;
  String get testimonial => throw _privateConstructorUsedError;
  FileDocument get cover => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  int? get age => throw _privateConstructorUsedError;
  FileDocument? get video => throw _privateConstructorUsedError;
  FileDocument? get audio => throw _privateConstructorUsedError;
  bool? get isFavorite => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $TestimonialCopyWith<Testimonial> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TestimonialCopyWith<$Res> {
  factory $TestimonialCopyWith(
          Testimonial value, $Res Function(Testimonial) then) =
      _$TestimonialCopyWithImpl<$Res, Testimonial>;
  @useResult
  $Res call(
      {String id,
      TestimonialType type,
      String name,
      String summary,
      String testimonial,
      FileDocument cover,
      DateTime createdAt,
      int? age,
      FileDocument? video,
      FileDocument? audio,
      bool? isFavorite,
      DateTime? updatedAt});

  $FileDocumentCopyWith<$Res> get cover;
  $FileDocumentCopyWith<$Res>? get video;
  $FileDocumentCopyWith<$Res>? get audio;
}

/// @nodoc
class _$TestimonialCopyWithImpl<$Res, $Val extends Testimonial>
    implements $TestimonialCopyWith<$Res> {
  _$TestimonialCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? name = null,
    Object? summary = null,
    Object? testimonial = null,
    Object? cover = null,
    Object? createdAt = null,
    Object? age = freezed,
    Object? video = freezed,
    Object? audio = freezed,
    Object? isFavorite = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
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
      cover: null == cover
          ? _value.cover
          : cover // ignore: cast_nullable_to_non_nullable
              as FileDocument,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int?,
      video: freezed == video
          ? _value.video
          : video // ignore: cast_nullable_to_non_nullable
              as FileDocument?,
      audio: freezed == audio
          ? _value.audio
          : audio // ignore: cast_nullable_to_non_nullable
              as FileDocument?,
      isFavorite: freezed == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $FileDocumentCopyWith<$Res> get cover {
    return $FileDocumentCopyWith<$Res>(_value.cover, (value) {
      return _then(_value.copyWith(cover: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $FileDocumentCopyWith<$Res>? get video {
    if (_value.video == null) {
      return null;
    }

    return $FileDocumentCopyWith<$Res>(_value.video!, (value) {
      return _then(_value.copyWith(video: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $FileDocumentCopyWith<$Res>? get audio {
    if (_value.audio == null) {
      return null;
    }

    return $FileDocumentCopyWith<$Res>(_value.audio!, (value) {
      return _then(_value.copyWith(audio: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TestimonialImplCopyWith<$Res>
    implements $TestimonialCopyWith<$Res> {
  factory _$$TestimonialImplCopyWith(
          _$TestimonialImpl value, $Res Function(_$TestimonialImpl) then) =
      __$$TestimonialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      TestimonialType type,
      String name,
      String summary,
      String testimonial,
      FileDocument cover,
      DateTime createdAt,
      int? age,
      FileDocument? video,
      FileDocument? audio,
      bool? isFavorite,
      DateTime? updatedAt});

  @override
  $FileDocumentCopyWith<$Res> get cover;
  @override
  $FileDocumentCopyWith<$Res>? get video;
  @override
  $FileDocumentCopyWith<$Res>? get audio;
}

/// @nodoc
class __$$TestimonialImplCopyWithImpl<$Res>
    extends _$TestimonialCopyWithImpl<$Res, _$TestimonialImpl>
    implements _$$TestimonialImplCopyWith<$Res> {
  __$$TestimonialImplCopyWithImpl(
      _$TestimonialImpl _value, $Res Function(_$TestimonialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? name = null,
    Object? summary = null,
    Object? testimonial = null,
    Object? cover = null,
    Object? createdAt = null,
    Object? age = freezed,
    Object? video = freezed,
    Object? audio = freezed,
    Object? isFavorite = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$TestimonialImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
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
      cover: null == cover
          ? _value.cover
          : cover // ignore: cast_nullable_to_non_nullable
              as FileDocument,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int?,
      video: freezed == video
          ? _value.video
          : video // ignore: cast_nullable_to_non_nullable
              as FileDocument?,
      audio: freezed == audio
          ? _value.audio
          : audio // ignore: cast_nullable_to_non_nullable
              as FileDocument?,
      isFavorite: freezed == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$TestimonialImpl implements _Testimonial {
  const _$TestimonialImpl(
      {required this.id,
      required this.type,
      required this.name,
      required this.summary,
      required this.testimonial,
      required this.cover,
      required this.createdAt,
      this.age,
      this.video,
      this.audio,
      this.isFavorite,
      this.updatedAt});

  factory _$TestimonialImpl.fromJson(Map<String, dynamic> json) =>
      _$$TestimonialImplFromJson(json);

  @override
  final String id;
  @override
  final TestimonialType type;
  @override
  final String name;
  @override
  final String summary;
  @override
  final String testimonial;
  @override
  final FileDocument cover;
  @override
  final DateTime createdAt;
  @override
  final int? age;
  @override
  final FileDocument? video;
  @override
  final FileDocument? audio;
  @override
  final bool? isFavorite;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Testimonial(id: $id, type: $type, name: $name, summary: $summary, testimonial: $testimonial, cover: $cover, createdAt: $createdAt, age: $age, video: $video, audio: $audio, isFavorite: $isFavorite, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TestimonialImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.testimonial, testimonial) ||
                other.testimonial == testimonial) &&
            (identical(other.cover, cover) || other.cover == cover) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.video, video) || other.video == video) &&
            (identical(other.audio, audio) || other.audio == audio) &&
            (identical(other.isFavorite, isFavorite) ||
                other.isFavorite == isFavorite) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, name, summary,
      testimonial, cover, createdAt, age, video, audio, isFavorite, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TestimonialImplCopyWith<_$TestimonialImpl> get copyWith =>
      __$$TestimonialImplCopyWithImpl<_$TestimonialImpl>(this, _$identity);
}

abstract class _Testimonial implements Testimonial {
  const factory _Testimonial(
      {required final String id,
      required final TestimonialType type,
      required final String name,
      required final String summary,
      required final String testimonial,
      required final FileDocument cover,
      required final DateTime createdAt,
      final int? age,
      final FileDocument? video,
      final FileDocument? audio,
      final bool? isFavorite,
      final DateTime? updatedAt}) = _$TestimonialImpl;

  factory _Testimonial.fromJson(Map<String, dynamic> json) =
      _$TestimonialImpl.fromJson;

  @override
  String get id;
  @override
  TestimonialType get type;
  @override
  String get name;
  @override
  String get summary;
  @override
  String get testimonial;
  @override
  FileDocument get cover;
  @override
  DateTime get createdAt;
  @override
  int? get age;
  @override
  FileDocument? get video;
  @override
  FileDocument? get audio;
  @override
  bool? get isFavorite;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$TestimonialImplCopyWith<_$TestimonialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
