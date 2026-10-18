// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_faq.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CreateFaq {
  int get order => throw _privateConstructorUsedError;
  String get question => throw _privateConstructorUsedError;
  String get answer => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateFaqCopyWith<CreateFaq> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateFaqCopyWith<$Res> {
  factory $CreateFaqCopyWith(CreateFaq value, $Res Function(CreateFaq) then) =
      _$CreateFaqCopyWithImpl<$Res, CreateFaq>;
  @useResult
  $Res call({int order, String question, String answer});
}

/// @nodoc
class _$CreateFaqCopyWithImpl<$Res, $Val extends CreateFaq>
    implements $CreateFaqCopyWith<$Res> {
  _$CreateFaqCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? question = null,
    Object? answer = null,
  }) {
    return _then(_value.copyWith(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      answer: null == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateFaqImplCopyWith<$Res>
    implements $CreateFaqCopyWith<$Res> {
  factory _$$CreateFaqImplCopyWith(
          _$CreateFaqImpl value, $Res Function(_$CreateFaqImpl) then) =
      __$$CreateFaqImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int order, String question, String answer});
}

/// @nodoc
class __$$CreateFaqImplCopyWithImpl<$Res>
    extends _$CreateFaqCopyWithImpl<$Res, _$CreateFaqImpl>
    implements _$$CreateFaqImplCopyWith<$Res> {
  __$$CreateFaqImplCopyWithImpl(
      _$CreateFaqImpl _value, $Res Function(_$CreateFaqImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? question = null,
    Object? answer = null,
  }) {
    return _then(_$CreateFaqImpl(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      answer: null == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake, includeIfNull: false, createFactory: false)
class _$CreateFaqImpl implements _CreateFaq {
  const _$CreateFaqImpl(
      {required this.order, required this.question, required this.answer});

  @override
  final int order;
  @override
  final String question;
  @override
  final String answer;

  @override
  String toString() {
    return 'CreateFaq(order: $order, question: $question, answer: $answer)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateFaqImpl &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.answer, answer) || other.answer == answer));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, order, question, answer);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateFaqImplCopyWith<_$CreateFaqImpl> get copyWith =>
      __$$CreateFaqImplCopyWithImpl<_$CreateFaqImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateFaqImplToJson(
      this,
    );
  }
}

abstract class _CreateFaq implements CreateFaq {
  const factory _CreateFaq(
      {required final int order,
      required final String question,
      required final String answer}) = _$CreateFaqImpl;

  @override
  int get order;
  @override
  String get question;
  @override
  String get answer;
  @override
  @JsonKey(ignore: true)
  _$$CreateFaqImplCopyWith<_$CreateFaqImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
