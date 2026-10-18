// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_link.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CreateLink {
  int get order => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateLinkCopyWith<CreateLink> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateLinkCopyWith<$Res> {
  factory $CreateLinkCopyWith(
          CreateLink value, $Res Function(CreateLink) then) =
      _$CreateLinkCopyWithImpl<$Res, CreateLink>;
  @useResult
  $Res call({int order, String title, String description, String url});
}

/// @nodoc
class _$CreateLinkCopyWithImpl<$Res, $Val extends CreateLink>
    implements $CreateLinkCopyWith<$Res> {
  _$CreateLinkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? title = null,
    Object? description = null,
    Object? url = null,
  }) {
    return _then(_value.copyWith(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateLinkImplCopyWith<$Res>
    implements $CreateLinkCopyWith<$Res> {
  factory _$$CreateLinkImplCopyWith(
          _$CreateLinkImpl value, $Res Function(_$CreateLinkImpl) then) =
      __$$CreateLinkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int order, String title, String description, String url});
}

/// @nodoc
class __$$CreateLinkImplCopyWithImpl<$Res>
    extends _$CreateLinkCopyWithImpl<$Res, _$CreateLinkImpl>
    implements _$$CreateLinkImplCopyWith<$Res> {
  __$$CreateLinkImplCopyWithImpl(
      _$CreateLinkImpl _value, $Res Function(_$CreateLinkImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? title = null,
    Object? description = null,
    Object? url = null,
  }) {
    return _then(_$CreateLinkImpl(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$CreateLinkImpl implements _CreateLink {
  const _$CreateLinkImpl(
      {required this.order,
      required this.title,
      required this.description,
      required this.url});

  @override
  final int order;
  @override
  final String title;
  @override
  final String description;
  @override
  final String url;

  @override
  String toString() {
    return 'CreateLink(order: $order, title: $title, description: $description, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateLinkImpl &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, order, title, description, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateLinkImplCopyWith<_$CreateLinkImpl> get copyWith =>
      __$$CreateLinkImplCopyWithImpl<_$CreateLinkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateLinkImplToJson(
      this,
    );
  }
}

abstract class _CreateLink implements CreateLink {
  const factory _CreateLink(
      {required final int order,
      required final String title,
      required final String description,
      required final String url}) = _$CreateLinkImpl;

  @override
  int get order;
  @override
  String get title;
  @override
  String get description;
  @override
  String get url;
  @override
  @JsonKey(ignore: true)
  _$$CreateLinkImplCopyWith<_$CreateLinkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
