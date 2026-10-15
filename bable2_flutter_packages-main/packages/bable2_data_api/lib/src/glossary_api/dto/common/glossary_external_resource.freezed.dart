// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'glossary_external_resource.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

GlossaryExternalResource _$GlossaryExternalResourceFromJson(
    Map<String, dynamic> json) {
  return _GlossaryExternalResource.fromJson(json);
}

/// @nodoc
mixin _$GlossaryExternalResource {
  String get title => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GlossaryExternalResourceCopyWith<GlossaryExternalResource> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GlossaryExternalResourceCopyWith<$Res> {
  factory $GlossaryExternalResourceCopyWith(GlossaryExternalResource value,
          $Res Function(GlossaryExternalResource) then) =
      _$GlossaryExternalResourceCopyWithImpl<$Res, GlossaryExternalResource>;
  @useResult
  $Res call({String title, String url});
}

/// @nodoc
class _$GlossaryExternalResourceCopyWithImpl<$Res,
        $Val extends GlossaryExternalResource>
    implements $GlossaryExternalResourceCopyWith<$Res> {
  _$GlossaryExternalResourceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? url = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GlossaryExternalResourceImplCopyWith<$Res>
    implements $GlossaryExternalResourceCopyWith<$Res> {
  factory _$$GlossaryExternalResourceImplCopyWith(
          _$GlossaryExternalResourceImpl value,
          $Res Function(_$GlossaryExternalResourceImpl) then) =
      __$$GlossaryExternalResourceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String url});
}

/// @nodoc
class __$$GlossaryExternalResourceImplCopyWithImpl<$Res>
    extends _$GlossaryExternalResourceCopyWithImpl<$Res,
        _$GlossaryExternalResourceImpl>
    implements _$$GlossaryExternalResourceImplCopyWith<$Res> {
  __$$GlossaryExternalResourceImplCopyWithImpl(
      _$GlossaryExternalResourceImpl _value,
      $Res Function(_$GlossaryExternalResourceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? url = null,
  }) {
    return _then(_$GlossaryExternalResourceImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
class _$GlossaryExternalResourceImpl implements _GlossaryExternalResource {
  const _$GlossaryExternalResourceImpl(
      {required this.title, required this.url});

  factory _$GlossaryExternalResourceImpl.fromJson(Map<String, dynamic> json) =>
      _$$GlossaryExternalResourceImplFromJson(json);

  @override
  final String title;
  @override
  final String url;

  @override
  String toString() {
    return 'GlossaryExternalResource(title: $title, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GlossaryExternalResourceImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, title, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GlossaryExternalResourceImplCopyWith<_$GlossaryExternalResourceImpl>
      get copyWith => __$$GlossaryExternalResourceImplCopyWithImpl<
          _$GlossaryExternalResourceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GlossaryExternalResourceImplToJson(
      this,
    );
  }
}

abstract class _GlossaryExternalResource implements GlossaryExternalResource {
  const factory _GlossaryExternalResource(
      {required final String title,
      required final String url}) = _$GlossaryExternalResourceImpl;

  factory _GlossaryExternalResource.fromJson(Map<String, dynamic> json) =
      _$GlossaryExternalResourceImpl.fromJson;

  @override
  String get title;
  @override
  String get url;
  @override
  @JsonKey(ignore: true)
  _$$GlossaryExternalResourceImplCopyWith<_$GlossaryExternalResourceImpl>
      get copyWith => throw _privateConstructorUsedError;
}
