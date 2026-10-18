// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diary_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

DiaryEntry _$DiaryEntryFromJson(Map<String, dynamic> json) {
  return _DiaryEntry.fromJson(json);
}

/// @nodoc
mixin _$DiaryEntry {
  String get id => throw _privateConstructorUsedError;
  DiaryEntryCategory get category => throw _privateConstructorUsedError;
  DiaryEntryType get type => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DiaryEntryExtraFields? get extraFields => throw _privateConstructorUsedError;
  List<FileDocument>? get attachments => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DiaryEntryCopyWith<DiaryEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DiaryEntryCopyWith<$Res> {
  factory $DiaryEntryCopyWith(
          DiaryEntry value, $Res Function(DiaryEntry) then) =
      _$DiaryEntryCopyWithImpl<$Res, DiaryEntry>;
  @useResult
  $Res call(
      {String id,
      DiaryEntryCategory category,
      DiaryEntryType type,
      DateTime createdAt,
      String? notes,
      DiaryEntryExtraFields? extraFields,
      List<FileDocument>? attachments,
      DateTime? updatedAt});

  $DiaryEntryExtraFieldsCopyWith<$Res>? get extraFields;
}

/// @nodoc
class _$DiaryEntryCopyWithImpl<$Res, $Val extends DiaryEntry>
    implements $DiaryEntryCopyWith<$Res> {
  _$DiaryEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? type = null,
    Object? createdAt = null,
    Object? notes = freezed,
    Object? extraFields = freezed,
    Object? attachments = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as DiaryEntryCategory,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as DiaryEntryType,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      extraFields: freezed == extraFields
          ? _value.extraFields
          : extraFields // ignore: cast_nullable_to_non_nullable
              as DiaryEntryExtraFields?,
      attachments: freezed == attachments
          ? _value.attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<FileDocument>?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DiaryEntryExtraFieldsCopyWith<$Res>? get extraFields {
    if (_value.extraFields == null) {
      return null;
    }

    return $DiaryEntryExtraFieldsCopyWith<$Res>(_value.extraFields!, (value) {
      return _then(_value.copyWith(extraFields: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DiaryEntryImplCopyWith<$Res>
    implements $DiaryEntryCopyWith<$Res> {
  factory _$$DiaryEntryImplCopyWith(
          _$DiaryEntryImpl value, $Res Function(_$DiaryEntryImpl) then) =
      __$$DiaryEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DiaryEntryCategory category,
      DiaryEntryType type,
      DateTime createdAt,
      String? notes,
      DiaryEntryExtraFields? extraFields,
      List<FileDocument>? attachments,
      DateTime? updatedAt});

  @override
  $DiaryEntryExtraFieldsCopyWith<$Res>? get extraFields;
}

/// @nodoc
class __$$DiaryEntryImplCopyWithImpl<$Res>
    extends _$DiaryEntryCopyWithImpl<$Res, _$DiaryEntryImpl>
    implements _$$DiaryEntryImplCopyWith<$Res> {
  __$$DiaryEntryImplCopyWithImpl(
      _$DiaryEntryImpl _value, $Res Function(_$DiaryEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? type = null,
    Object? createdAt = null,
    Object? notes = freezed,
    Object? extraFields = freezed,
    Object? attachments = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$DiaryEntryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as DiaryEntryCategory,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as DiaryEntryType,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      extraFields: freezed == extraFields
          ? _value.extraFields
          : extraFields // ignore: cast_nullable_to_non_nullable
              as DiaryEntryExtraFields?,
      attachments: freezed == attachments
          ? _value._attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<FileDocument>?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryImpl implements _DiaryEntry {
  const _$DiaryEntryImpl(
      {required this.id,
      required this.category,
      required this.type,
      required this.createdAt,
      this.notes,
      this.extraFields,
      final List<FileDocument>? attachments,
      this.updatedAt})
      : _attachments = attachments;

  factory _$DiaryEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$DiaryEntryImplFromJson(json);

  @override
  final String id;
  @override
  final DiaryEntryCategory category;
  @override
  final DiaryEntryType type;
  @override
  final DateTime createdAt;
  @override
  final String? notes;
  @override
  final DiaryEntryExtraFields? extraFields;
  final List<FileDocument>? _attachments;
  @override
  List<FileDocument>? get attachments {
    final value = _attachments;
    if (value == null) return null;
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'DiaryEntry(id: $id, category: $category, type: $type, createdAt: $createdAt, notes: $notes, extraFields: $extraFields, attachments: $attachments, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.extraFields, extraFields) ||
                other.extraFields == extraFields) &&
            const DeepCollectionEquality()
                .equals(other._attachments, _attachments) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      category,
      type,
      createdAt,
      notes,
      extraFields,
      const DeepCollectionEquality().hash(_attachments),
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryImplCopyWith<_$DiaryEntryImpl> get copyWith =>
      __$$DiaryEntryImplCopyWithImpl<_$DiaryEntryImpl>(this, _$identity);
}

abstract class _DiaryEntry implements DiaryEntry {
  const factory _DiaryEntry(
      {required final String id,
      required final DiaryEntryCategory category,
      required final DiaryEntryType type,
      required final DateTime createdAt,
      final String? notes,
      final DiaryEntryExtraFields? extraFields,
      final List<FileDocument>? attachments,
      final DateTime? updatedAt}) = _$DiaryEntryImpl;

  factory _DiaryEntry.fromJson(Map<String, dynamic> json) =
      _$DiaryEntryImpl.fromJson;

  @override
  String get id;
  @override
  DiaryEntryCategory get category;
  @override
  DiaryEntryType get type;
  @override
  DateTime get createdAt;
  @override
  String? get notes;
  @override
  DiaryEntryExtraFields? get extraFields;
  @override
  List<FileDocument>? get attachments;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$DiaryEntryImplCopyWith<_$DiaryEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DiaryEntryExtraFields _$DiaryEntryExtraFieldsFromJson(
    Map<String, dynamic> json) {
  switch (json['category']) {
    case 'bloodPressureMeasurement':
      return _DiaryEntryExtraFieldsBloodPressureMeasurement.fromJson(json);
    case 'conquest':
      return _DiaryEntryExtraFieldsConquest.fromJson(json);
    case 'fatigueState':
      return _DiaryEntryExtraFieldsFatigueState.fromJson(json);
    case 'feeding':
      return _DiaryEntryExtraFieldsFeeding.fromJson(json);
    case 'goalStage':
      return _DiaryEntryExtraFieldsGoalStage.fromJson(json);
    case 'medicationIntake':
      return _DiaryEntryExtraFieldsMedicationIntake.fromJson(json);
    case 'motorAbility':
      return _DiaryEntryExtraFieldsMotorAbility.fromJson(json);
    case 'recoveryProgress':
      return _DiaryEntryExtraFieldsRecoveryProgress.fromJson(json);
    case 'speakingAbility':
      return _DiaryEntryExtraFieldsSpeakingAbility.fromJson(json);
    case 'symptom':
      return _DiaryEntryExtraFieldsSymptom.fromJson(json);
    case 'healthQuestionnaire':
      return _DiaryEntryExtraFieldsHealthQuestionnaire.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'category', 'DiaryEntryExtraFields',
          'Invalid union type "${json['category']}"!');
  }
}

/// @nodoc
mixin _$DiaryEntryExtraFields {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DiaryEntryExtraFieldsCopyWith<$Res> {
  factory $DiaryEntryExtraFieldsCopyWith(DiaryEntryExtraFields value,
          $Res Function(DiaryEntryExtraFields) then) =
      _$DiaryEntryExtraFieldsCopyWithImpl<$Res, DiaryEntryExtraFields>;
}

/// @nodoc
class _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        $Val extends DiaryEntryExtraFields>
    implements $DiaryEntryExtraFieldsCopyWith<$Res> {
  _$DiaryEntryExtraFieldsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsBloodPressureMeasurementImplCopyWith<
    $Res> {
  factory _$$DiaryEntryExtraFieldsBloodPressureMeasurementImplCopyWith(
          _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl value,
          $Res Function(_$DiaryEntryExtraFieldsBloodPressureMeasurementImpl)
              then) =
      __$$DiaryEntryExtraFieldsBloodPressureMeasurementImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {double systolicBloodPressureValue, double diastolicBloodPressureValue});
}

/// @nodoc
class __$$DiaryEntryExtraFieldsBloodPressureMeasurementImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl>
    implements
        _$$DiaryEntryExtraFieldsBloodPressureMeasurementImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsBloodPressureMeasurementImplCopyWithImpl(
      _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsBloodPressureMeasurementImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? systolicBloodPressureValue = null,
    Object? diastolicBloodPressureValue = null,
  }) {
    return _then(_$DiaryEntryExtraFieldsBloodPressureMeasurementImpl(
      systolicBloodPressureValue: null == systolicBloodPressureValue
          ? _value.systolicBloodPressureValue
          : systolicBloodPressureValue // ignore: cast_nullable_to_non_nullable
              as double,
      diastolicBloodPressureValue: null == diastolicBloodPressureValue
          ? _value.diastolicBloodPressureValue
          : diastolicBloodPressureValue // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl
    implements _DiaryEntryExtraFieldsBloodPressureMeasurement {
  const _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl(
      {required this.systolicBloodPressureValue,
      required this.diastolicBloodPressureValue,
      final String? $type})
      : $type = $type ?? 'bloodPressureMeasurement';

  factory _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsBloodPressureMeasurementImplFromJson(json);

  @override
  final double systolicBloodPressureValue;
  @override
  final double diastolicBloodPressureValue;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.bloodPressureMeasurement(systolicBloodPressureValue: $systolicBloodPressureValue, diastolicBloodPressureValue: $diastolicBloodPressureValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl &&
            (identical(other.systolicBloodPressureValue,
                    systolicBloodPressureValue) ||
                other.systolicBloodPressureValue ==
                    systolicBloodPressureValue) &&
            (identical(other.diastolicBloodPressureValue,
                    diastolicBloodPressureValue) ||
                other.diastolicBloodPressureValue ==
                    diastolicBloodPressureValue));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, systolicBloodPressureValue, diastolicBloodPressureValue);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryExtraFieldsBloodPressureMeasurementImplCopyWith<
          _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl>
      get copyWith =>
          __$$DiaryEntryExtraFieldsBloodPressureMeasurementImplCopyWithImpl<
                  _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return bloodPressureMeasurement(
        systolicBloodPressureValue, diastolicBloodPressureValue);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return bloodPressureMeasurement?.call(
        systolicBloodPressureValue, diastolicBloodPressureValue);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (bloodPressureMeasurement != null) {
      return bloodPressureMeasurement(
          systolicBloodPressureValue, diastolicBloodPressureValue);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return bloodPressureMeasurement(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return bloodPressureMeasurement?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (bloodPressureMeasurement != null) {
      return bloodPressureMeasurement(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsBloodPressureMeasurement
    implements DiaryEntryExtraFields, DiaryEntryBloodPressure {
  const factory _DiaryEntryExtraFieldsBloodPressureMeasurement(
          {required final double systolicBloodPressureValue,
          required final double diastolicBloodPressureValue}) =
      _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl;

  factory _DiaryEntryExtraFieldsBloodPressureMeasurement.fromJson(
          Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl.fromJson;

  double get systolicBloodPressureValue;
  double get diastolicBloodPressureValue;
  @JsonKey(ignore: true)
  _$$DiaryEntryExtraFieldsBloodPressureMeasurementImplCopyWith<
          _$DiaryEntryExtraFieldsBloodPressureMeasurementImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsConquestImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsConquestImplCopyWith(
          _$DiaryEntryExtraFieldsConquestImpl value,
          $Res Function(_$DiaryEntryExtraFieldsConquestImpl) then) =
      __$$DiaryEntryExtraFieldsConquestImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String conquest});
}

/// @nodoc
class __$$DiaryEntryExtraFieldsConquestImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsConquestImpl>
    implements _$$DiaryEntryExtraFieldsConquestImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsConquestImplCopyWithImpl(
      _$DiaryEntryExtraFieldsConquestImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsConquestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conquest = null,
  }) {
    return _then(_$DiaryEntryExtraFieldsConquestImpl(
      conquest: null == conquest
          ? _value.conquest
          : conquest // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsConquestImpl
    implements _DiaryEntryExtraFieldsConquest {
  const _$DiaryEntryExtraFieldsConquestImpl(
      {required this.conquest, final String? $type})
      : $type = $type ?? 'conquest';

  factory _$DiaryEntryExtraFieldsConquestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsConquestImplFromJson(json);

  @override
  final String conquest;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.conquest(conquest: $conquest)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsConquestImpl &&
            (identical(other.conquest, conquest) ||
                other.conquest == conquest));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, conquest);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryExtraFieldsConquestImplCopyWith<
          _$DiaryEntryExtraFieldsConquestImpl>
      get copyWith => __$$DiaryEntryExtraFieldsConquestImplCopyWithImpl<
          _$DiaryEntryExtraFieldsConquestImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return conquest(this.conquest);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return conquest?.call(this.conquest);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (conquest != null) {
      return conquest(this.conquest);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return conquest(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return conquest?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (conquest != null) {
      return conquest(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsConquest
    implements DiaryEntryExtraFields, DiaryEntryConquest {
  const factory _DiaryEntryExtraFieldsConquest(
      {required final String conquest}) = _$DiaryEntryExtraFieldsConquestImpl;

  factory _DiaryEntryExtraFieldsConquest.fromJson(Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsConquestImpl.fromJson;

  String get conquest;
  @JsonKey(ignore: true)
  _$$DiaryEntryExtraFieldsConquestImplCopyWith<
          _$DiaryEntryExtraFieldsConquestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsFatigueStateImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsFatigueStateImplCopyWith(
          _$DiaryEntryExtraFieldsFatigueStateImpl value,
          $Res Function(_$DiaryEntryExtraFieldsFatigueStateImpl) then) =
      __$$DiaryEntryExtraFieldsFatigueStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DiaryEntryFatigueState fatigueState});
}

/// @nodoc
class __$$DiaryEntryExtraFieldsFatigueStateImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsFatigueStateImpl>
    implements _$$DiaryEntryExtraFieldsFatigueStateImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsFatigueStateImplCopyWithImpl(
      _$DiaryEntryExtraFieldsFatigueStateImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsFatigueStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fatigueState = null,
  }) {
    return _then(_$DiaryEntryExtraFieldsFatigueStateImpl(
      fatigueState: null == fatigueState
          ? _value.fatigueState
          : fatigueState // ignore: cast_nullable_to_non_nullable
              as DiaryEntryFatigueState,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsFatigueStateImpl
    implements _DiaryEntryExtraFieldsFatigueState {
  const _$DiaryEntryExtraFieldsFatigueStateImpl(
      {required this.fatigueState, final String? $type})
      : $type = $type ?? 'fatigueState';

  factory _$DiaryEntryExtraFieldsFatigueStateImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsFatigueStateImplFromJson(json);

  @override
  final DiaryEntryFatigueState fatigueState;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.fatigueState(fatigueState: $fatigueState)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsFatigueStateImpl &&
            (identical(other.fatigueState, fatigueState) ||
                other.fatigueState == fatigueState));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, fatigueState);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryExtraFieldsFatigueStateImplCopyWith<
          _$DiaryEntryExtraFieldsFatigueStateImpl>
      get copyWith => __$$DiaryEntryExtraFieldsFatigueStateImplCopyWithImpl<
          _$DiaryEntryExtraFieldsFatigueStateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return fatigueState(this.fatigueState);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return fatigueState?.call(this.fatigueState);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (fatigueState != null) {
      return fatigueState(this.fatigueState);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return fatigueState(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return fatigueState?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (fatigueState != null) {
      return fatigueState(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsFatigueState
    implements DiaryEntryExtraFields, DiaryEntryFatigue {
  const factory _DiaryEntryExtraFieldsFatigueState(
          {required final DiaryEntryFatigueState fatigueState}) =
      _$DiaryEntryExtraFieldsFatigueStateImpl;

  factory _DiaryEntryExtraFieldsFatigueState.fromJson(
          Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsFatigueStateImpl.fromJson;

  DiaryEntryFatigueState get fatigueState;
  @JsonKey(ignore: true)
  _$$DiaryEntryExtraFieldsFatigueStateImplCopyWith<
          _$DiaryEntryExtraFieldsFatigueStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsFeedingImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsFeedingImplCopyWith(
          _$DiaryEntryExtraFieldsFeedingImpl value,
          $Res Function(_$DiaryEntryExtraFieldsFeedingImpl) then) =
      __$$DiaryEntryExtraFieldsFeedingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DiaryEntryFeedingDifficulty feedingDifficulty});
}

/// @nodoc
class __$$DiaryEntryExtraFieldsFeedingImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsFeedingImpl>
    implements _$$DiaryEntryExtraFieldsFeedingImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsFeedingImplCopyWithImpl(
      _$DiaryEntryExtraFieldsFeedingImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsFeedingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? feedingDifficulty = null,
  }) {
    return _then(_$DiaryEntryExtraFieldsFeedingImpl(
      feedingDifficulty: null == feedingDifficulty
          ? _value.feedingDifficulty
          : feedingDifficulty // ignore: cast_nullable_to_non_nullable
              as DiaryEntryFeedingDifficulty,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsFeedingImpl
    implements _DiaryEntryExtraFieldsFeeding {
  const _$DiaryEntryExtraFieldsFeedingImpl(
      {required this.feedingDifficulty, final String? $type})
      : $type = $type ?? 'feeding';

  factory _$DiaryEntryExtraFieldsFeedingImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsFeedingImplFromJson(json);

  @override
  final DiaryEntryFeedingDifficulty feedingDifficulty;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.feeding(feedingDifficulty: $feedingDifficulty)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsFeedingImpl &&
            (identical(other.feedingDifficulty, feedingDifficulty) ||
                other.feedingDifficulty == feedingDifficulty));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, feedingDifficulty);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryExtraFieldsFeedingImplCopyWith<
          _$DiaryEntryExtraFieldsFeedingImpl>
      get copyWith => __$$DiaryEntryExtraFieldsFeedingImplCopyWithImpl<
          _$DiaryEntryExtraFieldsFeedingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return feeding(feedingDifficulty);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return feeding?.call(feedingDifficulty);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (feeding != null) {
      return feeding(feedingDifficulty);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return feeding(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return feeding?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (feeding != null) {
      return feeding(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsFeeding
    implements DiaryEntryExtraFields, DiaryEntryFeeding {
  const factory _DiaryEntryExtraFieldsFeeding(
          {required final DiaryEntryFeedingDifficulty feedingDifficulty}) =
      _$DiaryEntryExtraFieldsFeedingImpl;

  factory _DiaryEntryExtraFieldsFeeding.fromJson(Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsFeedingImpl.fromJson;

  DiaryEntryFeedingDifficulty get feedingDifficulty;
  @JsonKey(ignore: true)
  _$$DiaryEntryExtraFieldsFeedingImplCopyWith<
          _$DiaryEntryExtraFieldsFeedingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsGoalStageImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsGoalStageImplCopyWith(
          _$DiaryEntryExtraFieldsGoalStageImpl value,
          $Res Function(_$DiaryEntryExtraFieldsGoalStageImpl) then) =
      __$$DiaryEntryExtraFieldsGoalStageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String goalId, String goalStepId});
}

/// @nodoc
class __$$DiaryEntryExtraFieldsGoalStageImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsGoalStageImpl>
    implements _$$DiaryEntryExtraFieldsGoalStageImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsGoalStageImplCopyWithImpl(
      _$DiaryEntryExtraFieldsGoalStageImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsGoalStageImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? goalId = null,
    Object? goalStepId = null,
  }) {
    return _then(_$DiaryEntryExtraFieldsGoalStageImpl(
      goalId: null == goalId
          ? _value.goalId
          : goalId // ignore: cast_nullable_to_non_nullable
              as String,
      goalStepId: null == goalStepId
          ? _value.goalStepId
          : goalStepId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsGoalStageImpl
    implements _DiaryEntryExtraFieldsGoalStage {
  const _$DiaryEntryExtraFieldsGoalStageImpl(
      {required this.goalId, required this.goalStepId, final String? $type})
      : $type = $type ?? 'goalStage';

  factory _$DiaryEntryExtraFieldsGoalStageImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsGoalStageImplFromJson(json);

  @override
  final String goalId;
  @override
  final String goalStepId;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.goalStage(goalId: $goalId, goalStepId: $goalStepId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsGoalStageImpl &&
            (identical(other.goalId, goalId) || other.goalId == goalId) &&
            (identical(other.goalStepId, goalStepId) ||
                other.goalStepId == goalStepId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, goalId, goalStepId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryExtraFieldsGoalStageImplCopyWith<
          _$DiaryEntryExtraFieldsGoalStageImpl>
      get copyWith => __$$DiaryEntryExtraFieldsGoalStageImplCopyWithImpl<
          _$DiaryEntryExtraFieldsGoalStageImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return goalStage(goalId, goalStepId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return goalStage?.call(goalId, goalStepId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (goalStage != null) {
      return goalStage(goalId, goalStepId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return goalStage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return goalStage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (goalStage != null) {
      return goalStage(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsGoalStage
    implements DiaryEntryExtraFields, DiaryEntryGoalStage {
  const factory _DiaryEntryExtraFieldsGoalStage(
      {required final String goalId,
      required final String goalStepId}) = _$DiaryEntryExtraFieldsGoalStageImpl;

  factory _DiaryEntryExtraFieldsGoalStage.fromJson(Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsGoalStageImpl.fromJson;

  String get goalId;
  String get goalStepId;
  @JsonKey(ignore: true)
  _$$DiaryEntryExtraFieldsGoalStageImplCopyWith<
          _$DiaryEntryExtraFieldsGoalStageImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsMedicationIntakeImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsMedicationIntakeImplCopyWith(
          _$DiaryEntryExtraFieldsMedicationIntakeImpl value,
          $Res Function(_$DiaryEntryExtraFieldsMedicationIntakeImpl) then) =
      __$$DiaryEntryExtraFieldsMedicationIntakeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String drugName, bool? drugTaken});
}

/// @nodoc
class __$$DiaryEntryExtraFieldsMedicationIntakeImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsMedicationIntakeImpl>
    implements _$$DiaryEntryExtraFieldsMedicationIntakeImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsMedicationIntakeImplCopyWithImpl(
      _$DiaryEntryExtraFieldsMedicationIntakeImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsMedicationIntakeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? drugName = null,
    Object? drugTaken = freezed,
  }) {
    return _then(_$DiaryEntryExtraFieldsMedicationIntakeImpl(
      drugName: null == drugName
          ? _value.drugName
          : drugName // ignore: cast_nullable_to_non_nullable
              as String,
      drugTaken: freezed == drugTaken
          ? _value.drugTaken
          : drugTaken // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsMedicationIntakeImpl
    implements _DiaryEntryExtraFieldsMedicationIntake {
  const _$DiaryEntryExtraFieldsMedicationIntakeImpl(
      {required this.drugName, this.drugTaken, final String? $type})
      : $type = $type ?? 'medicationIntake';

  factory _$DiaryEntryExtraFieldsMedicationIntakeImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsMedicationIntakeImplFromJson(json);

  @override
  final String drugName;
  @override
  final bool? drugTaken;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.medicationIntake(drugName: $drugName, drugTaken: $drugTaken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsMedicationIntakeImpl &&
            (identical(other.drugName, drugName) ||
                other.drugName == drugName) &&
            (identical(other.drugTaken, drugTaken) ||
                other.drugTaken == drugTaken));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, drugName, drugTaken);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryExtraFieldsMedicationIntakeImplCopyWith<
          _$DiaryEntryExtraFieldsMedicationIntakeImpl>
      get copyWith => __$$DiaryEntryExtraFieldsMedicationIntakeImplCopyWithImpl<
          _$DiaryEntryExtraFieldsMedicationIntakeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return medicationIntake(drugName, drugTaken);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return medicationIntake?.call(drugName, drugTaken);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (medicationIntake != null) {
      return medicationIntake(drugName, drugTaken);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return medicationIntake(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return medicationIntake?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (medicationIntake != null) {
      return medicationIntake(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsMedicationIntake
    implements DiaryEntryExtraFields, DiaryEntryMedicationIntake {
  const factory _DiaryEntryExtraFieldsMedicationIntake(
      {required final String drugName,
      final bool? drugTaken}) = _$DiaryEntryExtraFieldsMedicationIntakeImpl;

  factory _DiaryEntryExtraFieldsMedicationIntake.fromJson(
          Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsMedicationIntakeImpl.fromJson;

  String get drugName;
  bool? get drugTaken;
  @JsonKey(ignore: true)
  _$$DiaryEntryExtraFieldsMedicationIntakeImplCopyWith<
          _$DiaryEntryExtraFieldsMedicationIntakeImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsMotorAbilityImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsMotorAbilityImplCopyWith(
          _$DiaryEntryExtraFieldsMotorAbilityImpl value,
          $Res Function(_$DiaryEntryExtraFieldsMotorAbilityImpl) then) =
      __$$DiaryEntryExtraFieldsMotorAbilityImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$DiaryEntryExtraFieldsMotorAbilityImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsMotorAbilityImpl>
    implements _$$DiaryEntryExtraFieldsMotorAbilityImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsMotorAbilityImplCopyWithImpl(
      _$DiaryEntryExtraFieldsMotorAbilityImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsMotorAbilityImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsMotorAbilityImpl
    implements _DiaryEntryExtraFieldsMotorAbility {
  const _$DiaryEntryExtraFieldsMotorAbilityImpl({final String? $type})
      : $type = $type ?? 'motorAbility';

  factory _$DiaryEntryExtraFieldsMotorAbilityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsMotorAbilityImplFromJson(json);

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.motorAbility()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsMotorAbilityImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return motorAbility();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return motorAbility?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (motorAbility != null) {
      return motorAbility();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return motorAbility(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return motorAbility?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (motorAbility != null) {
      return motorAbility(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsMotorAbility
    implements DiaryEntryExtraFields, DiaryEntryMotorAbility {
  const factory _DiaryEntryExtraFieldsMotorAbility() =
      _$DiaryEntryExtraFieldsMotorAbilityImpl;

  factory _DiaryEntryExtraFieldsMotorAbility.fromJson(
          Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsMotorAbilityImpl.fromJson;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsRecoveryProgressImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsRecoveryProgressImplCopyWith(
          _$DiaryEntryExtraFieldsRecoveryProgressImpl value,
          $Res Function(_$DiaryEntryExtraFieldsRecoveryProgressImpl) then) =
      __$$DiaryEntryExtraFieldsRecoveryProgressImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String progress});
}

/// @nodoc
class __$$DiaryEntryExtraFieldsRecoveryProgressImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsRecoveryProgressImpl>
    implements _$$DiaryEntryExtraFieldsRecoveryProgressImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsRecoveryProgressImplCopyWithImpl(
      _$DiaryEntryExtraFieldsRecoveryProgressImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsRecoveryProgressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? progress = null,
  }) {
    return _then(_$DiaryEntryExtraFieldsRecoveryProgressImpl(
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsRecoveryProgressImpl
    implements _DiaryEntryExtraFieldsRecoveryProgress {
  const _$DiaryEntryExtraFieldsRecoveryProgressImpl(
      {required this.progress, final String? $type})
      : $type = $type ?? 'recoveryProgress';

  factory _$DiaryEntryExtraFieldsRecoveryProgressImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsRecoveryProgressImplFromJson(json);

  @override
  final String progress;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.recoveryProgress(progress: $progress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsRecoveryProgressImpl &&
            (identical(other.progress, progress) ||
                other.progress == progress));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, progress);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryExtraFieldsRecoveryProgressImplCopyWith<
          _$DiaryEntryExtraFieldsRecoveryProgressImpl>
      get copyWith => __$$DiaryEntryExtraFieldsRecoveryProgressImplCopyWithImpl<
          _$DiaryEntryExtraFieldsRecoveryProgressImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return recoveryProgress(progress);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return recoveryProgress?.call(progress);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (recoveryProgress != null) {
      return recoveryProgress(progress);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return recoveryProgress(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return recoveryProgress?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (recoveryProgress != null) {
      return recoveryProgress(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsRecoveryProgress
    implements DiaryEntryExtraFields, DiaryEntryRecoveryProgress {
  const factory _DiaryEntryExtraFieldsRecoveryProgress(
          {required final String progress}) =
      _$DiaryEntryExtraFieldsRecoveryProgressImpl;

  factory _DiaryEntryExtraFieldsRecoveryProgress.fromJson(
          Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsRecoveryProgressImpl.fromJson;

  String get progress;
  @JsonKey(ignore: true)
  _$$DiaryEntryExtraFieldsRecoveryProgressImplCopyWith<
          _$DiaryEntryExtraFieldsRecoveryProgressImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsSpeakingAbilityImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsSpeakingAbilityImplCopyWith(
          _$DiaryEntryExtraFieldsSpeakingAbilityImpl value,
          $Res Function(_$DiaryEntryExtraFieldsSpeakingAbilityImpl) then) =
      __$$DiaryEntryExtraFieldsSpeakingAbilityImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$DiaryEntryExtraFieldsSpeakingAbilityImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsSpeakingAbilityImpl>
    implements _$$DiaryEntryExtraFieldsSpeakingAbilityImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsSpeakingAbilityImplCopyWithImpl(
      _$DiaryEntryExtraFieldsSpeakingAbilityImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsSpeakingAbilityImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsSpeakingAbilityImpl
    implements _DiaryEntryExtraFieldsSpeakingAbility {
  const _$DiaryEntryExtraFieldsSpeakingAbilityImpl({final String? $type})
      : $type = $type ?? 'speakingAbility';

  factory _$DiaryEntryExtraFieldsSpeakingAbilityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsSpeakingAbilityImplFromJson(json);

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.speakingAbility()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsSpeakingAbilityImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return speakingAbility();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return speakingAbility?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (speakingAbility != null) {
      return speakingAbility();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return speakingAbility(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return speakingAbility?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (speakingAbility != null) {
      return speakingAbility(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsSpeakingAbility
    implements DiaryEntryExtraFields, DiaryEntrySpeakingAbility {
  const factory _DiaryEntryExtraFieldsSpeakingAbility() =
      _$DiaryEntryExtraFieldsSpeakingAbilityImpl;

  factory _DiaryEntryExtraFieldsSpeakingAbility.fromJson(
          Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsSpeakingAbilityImpl.fromJson;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsSymptomImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsSymptomImplCopyWith(
          _$DiaryEntryExtraFieldsSymptomImpl value,
          $Res Function(_$DiaryEntryExtraFieldsSymptomImpl) then) =
      __$$DiaryEntryExtraFieldsSymptomImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String symptom, DateTime startDate});
}

/// @nodoc
class __$$DiaryEntryExtraFieldsSymptomImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsSymptomImpl>
    implements _$$DiaryEntryExtraFieldsSymptomImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsSymptomImplCopyWithImpl(
      _$DiaryEntryExtraFieldsSymptomImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsSymptomImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? symptom = null,
    Object? startDate = null,
  }) {
    return _then(_$DiaryEntryExtraFieldsSymptomImpl(
      symptom: null == symptom
          ? _value.symptom
          : symptom // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsSymptomImpl
    implements _DiaryEntryExtraFieldsSymptom {
  const _$DiaryEntryExtraFieldsSymptomImpl(
      {required this.symptom, required this.startDate, final String? $type})
      : $type = $type ?? 'symptom';

  factory _$DiaryEntryExtraFieldsSymptomImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsSymptomImplFromJson(json);

  @override
  final String symptom;
  @override
  final DateTime startDate;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.symptom(symptom: $symptom, startDate: $startDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsSymptomImpl &&
            (identical(other.symptom, symptom) || other.symptom == symptom) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, symptom, startDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryExtraFieldsSymptomImplCopyWith<
          _$DiaryEntryExtraFieldsSymptomImpl>
      get copyWith => __$$DiaryEntryExtraFieldsSymptomImplCopyWithImpl<
          _$DiaryEntryExtraFieldsSymptomImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return symptom(this.symptom, startDate);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return symptom?.call(this.symptom, startDate);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (symptom != null) {
      return symptom(this.symptom, startDate);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return symptom(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return symptom?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (symptom != null) {
      return symptom(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsSymptom
    implements DiaryEntryExtraFields, DiaryEntrySymptom {
  const factory _DiaryEntryExtraFieldsSymptom(
      {required final String symptom,
      required final DateTime startDate}) = _$DiaryEntryExtraFieldsSymptomImpl;

  factory _DiaryEntryExtraFieldsSymptom.fromJson(Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsSymptomImpl.fromJson;

  String get symptom;
  DateTime get startDate;
  @JsonKey(ignore: true)
  _$$DiaryEntryExtraFieldsSymptomImplCopyWith<
          _$DiaryEntryExtraFieldsSymptomImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DiaryEntryExtraFieldsHealthQuestionnaireImplCopyWith<$Res> {
  factory _$$DiaryEntryExtraFieldsHealthQuestionnaireImplCopyWith(
          _$DiaryEntryExtraFieldsHealthQuestionnaireImpl value,
          $Res Function(_$DiaryEntryExtraFieldsHealthQuestionnaireImpl) then) =
      __$$DiaryEntryExtraFieldsHealthQuestionnaireImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {DiaryEntryHealthQuestionnaireOptions questionOne,
      DiaryEntryHealthQuestionnaireOptions questionTwo,
      DiaryEntryHealthQuestionnaireOptions questionThree,
      DiaryEntryHealthQuestionnaireOptions questionFour,
      DiaryEntryHealthQuestionnaireOptions questionFive,
      DiaryEntryHealthQuestionnaireOptions questionSix,
      DiaryEntryHealthQuestionnaireOptions questionSeven,
      DiaryEntryHealthQuestionnaireOptions questionEight,
      DiaryEntryHealthQuestionnaireOptions questionNine,
      int totalScore,
      DiaryEntryDepressionSeverity depressionSeverity});
}

/// @nodoc
class __$$DiaryEntryExtraFieldsHealthQuestionnaireImplCopyWithImpl<$Res>
    extends _$DiaryEntryExtraFieldsCopyWithImpl<$Res,
        _$DiaryEntryExtraFieldsHealthQuestionnaireImpl>
    implements _$$DiaryEntryExtraFieldsHealthQuestionnaireImplCopyWith<$Res> {
  __$$DiaryEntryExtraFieldsHealthQuestionnaireImplCopyWithImpl(
      _$DiaryEntryExtraFieldsHealthQuestionnaireImpl _value,
      $Res Function(_$DiaryEntryExtraFieldsHealthQuestionnaireImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionOne = null,
    Object? questionTwo = null,
    Object? questionThree = null,
    Object? questionFour = null,
    Object? questionFive = null,
    Object? questionSix = null,
    Object? questionSeven = null,
    Object? questionEight = null,
    Object? questionNine = null,
    Object? totalScore = null,
    Object? depressionSeverity = null,
  }) {
    return _then(_$DiaryEntryExtraFieldsHealthQuestionnaireImpl(
      questionOne: null == questionOne
          ? _value.questionOne
          : questionOne // ignore: cast_nullable_to_non_nullable
              as DiaryEntryHealthQuestionnaireOptions,
      questionTwo: null == questionTwo
          ? _value.questionTwo
          : questionTwo // ignore: cast_nullable_to_non_nullable
              as DiaryEntryHealthQuestionnaireOptions,
      questionThree: null == questionThree
          ? _value.questionThree
          : questionThree // ignore: cast_nullable_to_non_nullable
              as DiaryEntryHealthQuestionnaireOptions,
      questionFour: null == questionFour
          ? _value.questionFour
          : questionFour // ignore: cast_nullable_to_non_nullable
              as DiaryEntryHealthQuestionnaireOptions,
      questionFive: null == questionFive
          ? _value.questionFive
          : questionFive // ignore: cast_nullable_to_non_nullable
              as DiaryEntryHealthQuestionnaireOptions,
      questionSix: null == questionSix
          ? _value.questionSix
          : questionSix // ignore: cast_nullable_to_non_nullable
              as DiaryEntryHealthQuestionnaireOptions,
      questionSeven: null == questionSeven
          ? _value.questionSeven
          : questionSeven // ignore: cast_nullable_to_non_nullable
              as DiaryEntryHealthQuestionnaireOptions,
      questionEight: null == questionEight
          ? _value.questionEight
          : questionEight // ignore: cast_nullable_to_non_nullable
              as DiaryEntryHealthQuestionnaireOptions,
      questionNine: null == questionNine
          ? _value.questionNine
          : questionNine // ignore: cast_nullable_to_non_nullable
              as DiaryEntryHealthQuestionnaireOptions,
      totalScore: null == totalScore
          ? _value.totalScore
          : totalScore // ignore: cast_nullable_to_non_nullable
              as int,
      depressionSeverity: null == depressionSeverity
          ? _value.depressionSeverity
          : depressionSeverity // ignore: cast_nullable_to_non_nullable
              as DiaryEntryDepressionSeverity,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$DiaryEntryExtraFieldsHealthQuestionnaireImpl
    implements _DiaryEntryExtraFieldsHealthQuestionnaire {
  const _$DiaryEntryExtraFieldsHealthQuestionnaireImpl(
      {required this.questionOne,
      required this.questionTwo,
      required this.questionThree,
      required this.questionFour,
      required this.questionFive,
      required this.questionSix,
      required this.questionSeven,
      required this.questionEight,
      required this.questionNine,
      required this.totalScore,
      required this.depressionSeverity,
      final String? $type})
      : $type = $type ?? 'healthQuestionnaire';

  factory _$DiaryEntryExtraFieldsHealthQuestionnaireImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DiaryEntryExtraFieldsHealthQuestionnaireImplFromJson(json);

  @override
  final DiaryEntryHealthQuestionnaireOptions questionOne;
  @override
  final DiaryEntryHealthQuestionnaireOptions questionTwo;
  @override
  final DiaryEntryHealthQuestionnaireOptions questionThree;
  @override
  final DiaryEntryHealthQuestionnaireOptions questionFour;
  @override
  final DiaryEntryHealthQuestionnaireOptions questionFive;
  @override
  final DiaryEntryHealthQuestionnaireOptions questionSix;
  @override
  final DiaryEntryHealthQuestionnaireOptions questionSeven;
  @override
  final DiaryEntryHealthQuestionnaireOptions questionEight;
  @override
  final DiaryEntryHealthQuestionnaireOptions questionNine;
  @override
  final int totalScore;
  @override
  final DiaryEntryDepressionSeverity depressionSeverity;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'DiaryEntryExtraFields.healthQuestionnaire(questionOne: $questionOne, questionTwo: $questionTwo, questionThree: $questionThree, questionFour: $questionFour, questionFive: $questionFive, questionSix: $questionSix, questionSeven: $questionSeven, questionEight: $questionEight, questionNine: $questionNine, totalScore: $totalScore, depressionSeverity: $depressionSeverity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiaryEntryExtraFieldsHealthQuestionnaireImpl &&
            (identical(other.questionOne, questionOne) ||
                other.questionOne == questionOne) &&
            (identical(other.questionTwo, questionTwo) ||
                other.questionTwo == questionTwo) &&
            (identical(other.questionThree, questionThree) ||
                other.questionThree == questionThree) &&
            (identical(other.questionFour, questionFour) ||
                other.questionFour == questionFour) &&
            (identical(other.questionFive, questionFive) ||
                other.questionFive == questionFive) &&
            (identical(other.questionSix, questionSix) ||
                other.questionSix == questionSix) &&
            (identical(other.questionSeven, questionSeven) ||
                other.questionSeven == questionSeven) &&
            (identical(other.questionEight, questionEight) ||
                other.questionEight == questionEight) &&
            (identical(other.questionNine, questionNine) ||
                other.questionNine == questionNine) &&
            (identical(other.totalScore, totalScore) ||
                other.totalScore == totalScore) &&
            (identical(other.depressionSeverity, depressionSeverity) ||
                other.depressionSeverity == depressionSeverity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      questionOne,
      questionTwo,
      questionThree,
      questionFour,
      questionFive,
      questionSix,
      questionSeven,
      questionEight,
      questionNine,
      totalScore,
      depressionSeverity);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiaryEntryExtraFieldsHealthQuestionnaireImplCopyWith<
          _$DiaryEntryExtraFieldsHealthQuestionnaireImpl>
      get copyWith =>
          __$$DiaryEntryExtraFieldsHealthQuestionnaireImplCopyWithImpl<
              _$DiaryEntryExtraFieldsHealthQuestionnaireImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)
        bloodPressureMeasurement,
    required TResult Function(String conquest) conquest,
    required TResult Function(DiaryEntryFatigueState fatigueState) fatigueState,
    required TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)
        feeding,
    required TResult Function(String goalId, String goalStepId) goalStage,
    required TResult Function(String drugName, bool? drugTaken)
        medicationIntake,
    required TResult Function() motorAbility,
    required TResult Function(String progress) recoveryProgress,
    required TResult Function() speakingAbility,
    required TResult Function(String symptom, DateTime startDate) symptom,
    required TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)
        healthQuestionnaire,
  }) {
    return healthQuestionnaire(
        questionOne,
        questionTwo,
        questionThree,
        questionFour,
        questionFive,
        questionSix,
        questionSeven,
        questionEight,
        questionNine,
        totalScore,
        depressionSeverity);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult? Function(String conquest)? conquest,
    TResult? Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult? Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult? Function(String goalId, String goalStepId)? goalStage,
    TResult? Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult? Function()? motorAbility,
    TResult? Function(String progress)? recoveryProgress,
    TResult? Function()? speakingAbility,
    TResult? Function(String symptom, DateTime startDate)? symptom,
    TResult? Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
  }) {
    return healthQuestionnaire?.call(
        questionOne,
        questionTwo,
        questionThree,
        questionFour,
        questionFive,
        questionSix,
        questionSeven,
        questionEight,
        questionNine,
        totalScore,
        depressionSeverity);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double systolicBloodPressureValue,
            double diastolicBloodPressureValue)?
        bloodPressureMeasurement,
    TResult Function(String conquest)? conquest,
    TResult Function(DiaryEntryFatigueState fatigueState)? fatigueState,
    TResult Function(DiaryEntryFeedingDifficulty feedingDifficulty)? feeding,
    TResult Function(String goalId, String goalStepId)? goalStage,
    TResult Function(String drugName, bool? drugTaken)? medicationIntake,
    TResult Function()? motorAbility,
    TResult Function(String progress)? recoveryProgress,
    TResult Function()? speakingAbility,
    TResult Function(String symptom, DateTime startDate)? symptom,
    TResult Function(
            DiaryEntryHealthQuestionnaireOptions questionOne,
            DiaryEntryHealthQuestionnaireOptions questionTwo,
            DiaryEntryHealthQuestionnaireOptions questionThree,
            DiaryEntryHealthQuestionnaireOptions questionFour,
            DiaryEntryHealthQuestionnaireOptions questionFive,
            DiaryEntryHealthQuestionnaireOptions questionSix,
            DiaryEntryHealthQuestionnaireOptions questionSeven,
            DiaryEntryHealthQuestionnaireOptions questionEight,
            DiaryEntryHealthQuestionnaireOptions questionNine,
            int totalScore,
            DiaryEntryDepressionSeverity depressionSeverity)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (healthQuestionnaire != null) {
      return healthQuestionnaire(
          questionOne,
          questionTwo,
          questionThree,
          questionFour,
          questionFive,
          questionSix,
          questionSeven,
          questionEight,
          questionNine,
          totalScore,
          depressionSeverity);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(
            _DiaryEntryExtraFieldsBloodPressureMeasurement value)
        bloodPressureMeasurement,
    required TResult Function(_DiaryEntryExtraFieldsConquest value) conquest,
    required TResult Function(_DiaryEntryExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_DiaryEntryExtraFieldsFeeding value) feeding,
    required TResult Function(_DiaryEntryExtraFieldsGoalStage value) goalStage,
    required TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_DiaryEntryExtraFieldsMotorAbility value)
        motorAbility,
    required TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)
        speakingAbility,
    required TResult Function(_DiaryEntryExtraFieldsSymptom value) symptom,
    required TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return healthQuestionnaire(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult? Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult? Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult? Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult? Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult? Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult? Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult? Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return healthQuestionnaire?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DiaryEntryExtraFieldsBloodPressureMeasurement value)?
        bloodPressureMeasurement,
    TResult Function(_DiaryEntryExtraFieldsConquest value)? conquest,
    TResult Function(_DiaryEntryExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_DiaryEntryExtraFieldsFeeding value)? feeding,
    TResult Function(_DiaryEntryExtraFieldsGoalStage value)? goalStage,
    TResult Function(_DiaryEntryExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_DiaryEntryExtraFieldsMotorAbility value)? motorAbility,
    TResult Function(_DiaryEntryExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_DiaryEntryExtraFieldsSpeakingAbility value)?
        speakingAbility,
    TResult Function(_DiaryEntryExtraFieldsSymptom value)? symptom,
    TResult Function(_DiaryEntryExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (healthQuestionnaire != null) {
      return healthQuestionnaire(this);
    }
    return orElse();
  }
}

abstract class _DiaryEntryExtraFieldsHealthQuestionnaire
    implements DiaryEntryExtraFields, DiaryEntryHealthQuestionnaireResponse {
  const factory _DiaryEntryExtraFieldsHealthQuestionnaire(
          {required final DiaryEntryHealthQuestionnaireOptions questionOne,
          required final DiaryEntryHealthQuestionnaireOptions questionTwo,
          required final DiaryEntryHealthQuestionnaireOptions questionThree,
          required final DiaryEntryHealthQuestionnaireOptions questionFour,
          required final DiaryEntryHealthQuestionnaireOptions questionFive,
          required final DiaryEntryHealthQuestionnaireOptions questionSix,
          required final DiaryEntryHealthQuestionnaireOptions questionSeven,
          required final DiaryEntryHealthQuestionnaireOptions questionEight,
          required final DiaryEntryHealthQuestionnaireOptions questionNine,
          required final int totalScore,
          required final DiaryEntryDepressionSeverity depressionSeverity}) =
      _$DiaryEntryExtraFieldsHealthQuestionnaireImpl;

  factory _DiaryEntryExtraFieldsHealthQuestionnaire.fromJson(
          Map<String, dynamic> json) =
      _$DiaryEntryExtraFieldsHealthQuestionnaireImpl.fromJson;

  DiaryEntryHealthQuestionnaireOptions get questionOne;
  DiaryEntryHealthQuestionnaireOptions get questionTwo;
  DiaryEntryHealthQuestionnaireOptions get questionThree;
  DiaryEntryHealthQuestionnaireOptions get questionFour;
  DiaryEntryHealthQuestionnaireOptions get questionFive;
  DiaryEntryHealthQuestionnaireOptions get questionSix;
  DiaryEntryHealthQuestionnaireOptions get questionSeven;
  DiaryEntryHealthQuestionnaireOptions get questionEight;
  DiaryEntryHealthQuestionnaireOptions get questionNine;
  int get totalScore;
  DiaryEntryDepressionSeverity get depressionSeverity;
  @JsonKey(ignore: true)
  _$$DiaryEntryExtraFieldsHealthQuestionnaireImplCopyWith<
          _$DiaryEntryExtraFieldsHealthQuestionnaireImpl>
      get copyWith => throw _privateConstructorUsedError;
}
