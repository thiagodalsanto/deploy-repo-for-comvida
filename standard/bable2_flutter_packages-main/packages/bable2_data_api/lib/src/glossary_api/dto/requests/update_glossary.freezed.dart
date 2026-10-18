// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_glossary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$UpdateGlossary {
  String get term => throw _privateConstructorUsedError;
  String get definition => throw _privateConstructorUsedError;
  List<GlossaryExternalResource> get externalResources =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateGlossaryCopyWith<UpdateGlossary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateGlossaryCopyWith<$Res> {
  factory $UpdateGlossaryCopyWith(
          UpdateGlossary value, $Res Function(UpdateGlossary) then) =
      _$UpdateGlossaryCopyWithImpl<$Res, UpdateGlossary>;
  @useResult
  $Res call(
      {String term,
      String definition,
      List<GlossaryExternalResource> externalResources});
}

/// @nodoc
class _$UpdateGlossaryCopyWithImpl<$Res, $Val extends UpdateGlossary>
    implements $UpdateGlossaryCopyWith<$Res> {
  _$UpdateGlossaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? term = null,
    Object? definition = null,
    Object? externalResources = null,
  }) {
    return _then(_value.copyWith(
      term: null == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
              as String,
      definition: null == definition
          ? _value.definition
          : definition // ignore: cast_nullable_to_non_nullable
              as String,
      externalResources: null == externalResources
          ? _value.externalResources
          : externalResources // ignore: cast_nullable_to_non_nullable
              as List<GlossaryExternalResource>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateGlossaryImplCopyWith<$Res>
    implements $UpdateGlossaryCopyWith<$Res> {
  factory _$$UpdateGlossaryImplCopyWith(_$UpdateGlossaryImpl value,
          $Res Function(_$UpdateGlossaryImpl) then) =
      __$$UpdateGlossaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String term,
      String definition,
      List<GlossaryExternalResource> externalResources});
}

/// @nodoc
class __$$UpdateGlossaryImplCopyWithImpl<$Res>
    extends _$UpdateGlossaryCopyWithImpl<$Res, _$UpdateGlossaryImpl>
    implements _$$UpdateGlossaryImplCopyWith<$Res> {
  __$$UpdateGlossaryImplCopyWithImpl(
      _$UpdateGlossaryImpl _value, $Res Function(_$UpdateGlossaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? term = null,
    Object? definition = null,
    Object? externalResources = null,
  }) {
    return _then(_$UpdateGlossaryImpl(
      term: null == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
              as String,
      definition: null == definition
          ? _value.definition
          : definition // ignore: cast_nullable_to_non_nullable
              as String,
      externalResources: null == externalResources
          ? _value._externalResources
          : externalResources // ignore: cast_nullable_to_non_nullable
              as List<GlossaryExternalResource>,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$UpdateGlossaryImpl implements _UpdateGlossary {
  const _$UpdateGlossaryImpl(
      {required this.term,
      required this.definition,
      required final List<GlossaryExternalResource> externalResources})
      : _externalResources = externalResources;

  @override
  final String term;
  @override
  final String definition;
  final List<GlossaryExternalResource> _externalResources;
  @override
  List<GlossaryExternalResource> get externalResources {
    if (_externalResources is EqualUnmodifiableListView)
      return _externalResources;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_externalResources);
  }

  @override
  String toString() {
    return 'UpdateGlossary(term: $term, definition: $definition, externalResources: $externalResources)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateGlossaryImpl &&
            (identical(other.term, term) || other.term == term) &&
            (identical(other.definition, definition) ||
                other.definition == definition) &&
            const DeepCollectionEquality()
                .equals(other._externalResources, _externalResources));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, term, definition,
      const DeepCollectionEquality().hash(_externalResources));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateGlossaryImplCopyWith<_$UpdateGlossaryImpl> get copyWith =>
      __$$UpdateGlossaryImplCopyWithImpl<_$UpdateGlossaryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateGlossaryImplToJson(
      this,
    );
  }
}

abstract class _UpdateGlossary implements UpdateGlossary {
  const factory _UpdateGlossary(
          {required final String term,
          required final String definition,
          required final List<GlossaryExternalResource> externalResources}) =
      _$UpdateGlossaryImpl;

  @override
  String get term;
  @override
  String get definition;
  @override
  List<GlossaryExternalResource> get externalResources;
  @override
  @JsonKey(ignore: true)
  _$$UpdateGlossaryImplCopyWith<_$UpdateGlossaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
