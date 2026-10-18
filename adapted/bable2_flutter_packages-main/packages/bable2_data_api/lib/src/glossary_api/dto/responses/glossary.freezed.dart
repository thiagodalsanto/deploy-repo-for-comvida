// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'glossary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

Glossary _$GlossaryFromJson(Map<String, dynamic> json) {
  return _Glossary.fromJson(json);
}

/// @nodoc
mixin _$Glossary {
  String get id => throw _privateConstructorUsedError;
  String get term => throw _privateConstructorUsedError;
  String get definition => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  List<GlossaryExternalResource> get externalResources =>
      throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GlossaryCopyWith<Glossary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GlossaryCopyWith<$Res> {
  factory $GlossaryCopyWith(Glossary value, $Res Function(Glossary) then) =
      _$GlossaryCopyWithImpl<$Res, Glossary>;
  @useResult
  $Res call(
      {String id,
      String term,
      String definition,
      DateTime createdAt,
      List<GlossaryExternalResource> externalResources,
      DateTime? updatedAt});
}

/// @nodoc
class _$GlossaryCopyWithImpl<$Res, $Val extends Glossary>
    implements $GlossaryCopyWith<$Res> {
  _$GlossaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? term = null,
    Object? definition = null,
    Object? createdAt = null,
    Object? externalResources = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      term: null == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
              as String,
      definition: null == definition
          ? _value.definition
          : definition // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      externalResources: null == externalResources
          ? _value.externalResources
          : externalResources // ignore: cast_nullable_to_non_nullable
              as List<GlossaryExternalResource>,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GlossaryImplCopyWith<$Res>
    implements $GlossaryCopyWith<$Res> {
  factory _$$GlossaryImplCopyWith(
          _$GlossaryImpl value, $Res Function(_$GlossaryImpl) then) =
      __$$GlossaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String term,
      String definition,
      DateTime createdAt,
      List<GlossaryExternalResource> externalResources,
      DateTime? updatedAt});
}

/// @nodoc
class __$$GlossaryImplCopyWithImpl<$Res>
    extends _$GlossaryCopyWithImpl<$Res, _$GlossaryImpl>
    implements _$$GlossaryImplCopyWith<$Res> {
  __$$GlossaryImplCopyWithImpl(
      _$GlossaryImpl _value, $Res Function(_$GlossaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? term = null,
    Object? definition = null,
    Object? createdAt = null,
    Object? externalResources = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$GlossaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      term: null == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
              as String,
      definition: null == definition
          ? _value.definition
          : definition // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      externalResources: null == externalResources
          ? _value._externalResources
          : externalResources // ignore: cast_nullable_to_non_nullable
              as List<GlossaryExternalResource>,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$GlossaryImpl implements _Glossary {
  const _$GlossaryImpl(
      {required this.id,
      required this.term,
      required this.definition,
      required this.createdAt,
      required final List<GlossaryExternalResource> externalResources,
      this.updatedAt})
      : _externalResources = externalResources;

  factory _$GlossaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$GlossaryImplFromJson(json);

  @override
  final String id;
  @override
  final String term;
  @override
  final String definition;
  @override
  final DateTime createdAt;
  final List<GlossaryExternalResource> _externalResources;
  @override
  List<GlossaryExternalResource> get externalResources {
    if (_externalResources is EqualUnmodifiableListView)
      return _externalResources;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_externalResources);
  }

  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Glossary(id: $id, term: $term, definition: $definition, createdAt: $createdAt, externalResources: $externalResources, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GlossaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.term, term) || other.term == term) &&
            (identical(other.definition, definition) ||
                other.definition == definition) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality()
                .equals(other._externalResources, _externalResources) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, term, definition, createdAt,
      const DeepCollectionEquality().hash(_externalResources), updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GlossaryImplCopyWith<_$GlossaryImpl> get copyWith =>
      __$$GlossaryImplCopyWithImpl<_$GlossaryImpl>(this, _$identity);
}

abstract class _Glossary implements Glossary {
  const factory _Glossary(
      {required final String id,
      required final String term,
      required final String definition,
      required final DateTime createdAt,
      required final List<GlossaryExternalResource> externalResources,
      final DateTime? updatedAt}) = _$GlossaryImpl;

  factory _Glossary.fromJson(Map<String, dynamic> json) =
      _$GlossaryImpl.fromJson;

  @override
  String get id;
  @override
  String get term;
  @override
  String get definition;
  @override
  DateTime get createdAt;
  @override
  List<GlossaryExternalResource> get externalResources;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$GlossaryImplCopyWith<_$GlossaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
