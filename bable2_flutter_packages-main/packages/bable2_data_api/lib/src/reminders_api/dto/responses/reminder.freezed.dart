// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

Reminder _$ReminderFromJson(Map<String, dynamic> json) {
  return _Reminder.fromJson(json);
}

/// @nodoc
mixin _$Reminder {
  String get id => throw _privateConstructorUsedError;
  ReminderCategory get category => throw _privateConstructorUsedError;
  Set<ReminderWeekday> get weekdays => throw _privateConstructorUsedError;
  Set<int> get time => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  ReminderExtraFields? get extraFields => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ReminderCopyWith<Reminder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReminderCopyWith<$Res> {
  factory $ReminderCopyWith(Reminder value, $Res Function(Reminder) then) =
      _$ReminderCopyWithImpl<$Res, Reminder>;
  @useResult
  $Res call(
      {String id,
      ReminderCategory category,
      Set<ReminderWeekday> weekdays,
      Set<int> time,
      DateTime createdAt,
      ReminderExtraFields? extraFields,
      DateTime? updatedAt});

  $ReminderExtraFieldsCopyWith<$Res>? get extraFields;
}

/// @nodoc
class _$ReminderCopyWithImpl<$Res, $Val extends Reminder>
    implements $ReminderCopyWith<$Res> {
  _$ReminderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? weekdays = null,
    Object? time = null,
    Object? createdAt = null,
    Object? extraFields = freezed,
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
              as ReminderCategory,
      weekdays: null == weekdays
          ? _value.weekdays
          : weekdays // ignore: cast_nullable_to_non_nullable
              as Set<ReminderWeekday>,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as Set<int>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      extraFields: freezed == extraFields
          ? _value.extraFields
          : extraFields // ignore: cast_nullable_to_non_nullable
              as ReminderExtraFields?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ReminderExtraFieldsCopyWith<$Res>? get extraFields {
    if (_value.extraFields == null) {
      return null;
    }

    return $ReminderExtraFieldsCopyWith<$Res>(_value.extraFields!, (value) {
      return _then(_value.copyWith(extraFields: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReminderImplCopyWith<$Res>
    implements $ReminderCopyWith<$Res> {
  factory _$$ReminderImplCopyWith(
          _$ReminderImpl value, $Res Function(_$ReminderImpl) then) =
      __$$ReminderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      ReminderCategory category,
      Set<ReminderWeekday> weekdays,
      Set<int> time,
      DateTime createdAt,
      ReminderExtraFields? extraFields,
      DateTime? updatedAt});

  @override
  $ReminderExtraFieldsCopyWith<$Res>? get extraFields;
}

/// @nodoc
class __$$ReminderImplCopyWithImpl<$Res>
    extends _$ReminderCopyWithImpl<$Res, _$ReminderImpl>
    implements _$$ReminderImplCopyWith<$Res> {
  __$$ReminderImplCopyWithImpl(
      _$ReminderImpl _value, $Res Function(_$ReminderImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? weekdays = null,
    Object? time = null,
    Object? createdAt = null,
    Object? extraFields = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ReminderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as ReminderCategory,
      weekdays: null == weekdays
          ? _value._weekdays
          : weekdays // ignore: cast_nullable_to_non_nullable
              as Set<ReminderWeekday>,
      time: null == time
          ? _value._time
          : time // ignore: cast_nullable_to_non_nullable
              as Set<int>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      extraFields: freezed == extraFields
          ? _value.extraFields
          : extraFields // ignore: cast_nullable_to_non_nullable
              as ReminderExtraFields?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ReminderImpl implements _Reminder {
  const _$ReminderImpl(
      {required this.id,
      required this.category,
      required final Set<ReminderWeekday> weekdays,
      required final Set<int> time,
      required this.createdAt,
      this.extraFields,
      this.updatedAt})
      : _weekdays = weekdays,
        _time = time;

  factory _$ReminderImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReminderImplFromJson(json);

  @override
  final String id;
  @override
  final ReminderCategory category;
  final Set<ReminderWeekday> _weekdays;
  @override
  Set<ReminderWeekday> get weekdays {
    if (_weekdays is EqualUnmodifiableSetView) return _weekdays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_weekdays);
  }

  final Set<int> _time;
  @override
  Set<int> get time {
    if (_time is EqualUnmodifiableSetView) return _time;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_time);
  }

  @override
  final DateTime createdAt;
  @override
  final ReminderExtraFields? extraFields;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Reminder(id: $id, category: $category, weekdays: $weekdays, time: $time, createdAt: $createdAt, extraFields: $extraFields, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._weekdays, _weekdays) &&
            const DeepCollectionEquality().equals(other._time, _time) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.extraFields, extraFields) ||
                other.extraFields == extraFields) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      category,
      const DeepCollectionEquality().hash(_weekdays),
      const DeepCollectionEquality().hash(_time),
      createdAt,
      extraFields,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReminderImplCopyWith<_$ReminderImpl> get copyWith =>
      __$$ReminderImplCopyWithImpl<_$ReminderImpl>(this, _$identity);
}

abstract class _Reminder implements Reminder {
  const factory _Reminder(
      {required final String id,
      required final ReminderCategory category,
      required final Set<ReminderWeekday> weekdays,
      required final Set<int> time,
      required final DateTime createdAt,
      final ReminderExtraFields? extraFields,
      final DateTime? updatedAt}) = _$ReminderImpl;

  factory _Reminder.fromJson(Map<String, dynamic> json) =
      _$ReminderImpl.fromJson;

  @override
  String get id;
  @override
  ReminderCategory get category;
  @override
  Set<ReminderWeekday> get weekdays;
  @override
  Set<int> get time;
  @override
  DateTime get createdAt;
  @override
  ReminderExtraFields? get extraFields;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ReminderImplCopyWith<_$ReminderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReminderExtraFields _$ReminderExtraFieldsFromJson(Map<String, dynamic> json) {
  switch (json['category']) {
    case 'medicationIntake':
      return _ReminderExtraFieldsMedicationIntake.fromJson(json);
    case 'bloodPressureMeasurement':
      return _ReminderExtraFieldsBloodPressure.fromJson(json);
    case 'fatigueState':
      return _ReminderExtraFieldsFatigueState.fromJson(json);
    case 'recoveryProgress':
      return _ReminderExtraFieldsRecoveryProgress.fromJson(json);
    case 'feeding':
      return _ReminderExtraFieldsFeeding.fromJson(json);
    case 'doctorAppointment':
      return _ReminderExtraFieldsDoctorAppointment.fromJson(json);
    case 'healthQuestionnaire':
      return _ReminderExtraFieldsHealthQuestionnaire.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'category', 'ReminderExtraFields',
          'Invalid union type "${json['category']}"!');
  }
}

/// @nodoc
mixin _$ReminderExtraFields {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String drugName, String? notes) medicationIntake,
    required TResult Function() bloodPressureMeasurement,
    required TResult Function() fatigueState,
    required TResult Function() recoveryProgress,
    required TResult Function() feeding,
    required TResult Function(String? notes) doctorAppointment,
    required TResult Function() healthQuestionnaire,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String drugName, String? notes)? medicationIntake,
    TResult? Function()? bloodPressureMeasurement,
    TResult? Function()? fatigueState,
    TResult? Function()? recoveryProgress,
    TResult? Function()? feeding,
    TResult? Function(String? notes)? doctorAppointment,
    TResult? Function()? healthQuestionnaire,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String drugName, String? notes)? medicationIntake,
    TResult Function()? bloodPressureMeasurement,
    TResult Function()? fatigueState,
    TResult Function()? recoveryProgress,
    TResult Function()? feeding,
    TResult Function(String? notes)? doctorAppointment,
    TResult Function()? healthQuestionnaire,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ReminderExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_ReminderExtraFieldsBloodPressure value)
        bloodPressureMeasurement,
    required TResult Function(_ReminderExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_ReminderExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_ReminderExtraFieldsFeeding value) feeding,
    required TResult Function(_ReminderExtraFieldsDoctorAppointment value)
        doctorAppointment,
    required TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult? Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult? Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult? Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReminderExtraFieldsCopyWith<$Res> {
  factory $ReminderExtraFieldsCopyWith(
          ReminderExtraFields value, $Res Function(ReminderExtraFields) then) =
      _$ReminderExtraFieldsCopyWithImpl<$Res, ReminderExtraFields>;
}

/// @nodoc
class _$ReminderExtraFieldsCopyWithImpl<$Res, $Val extends ReminderExtraFields>
    implements $ReminderExtraFieldsCopyWith<$Res> {
  _$ReminderExtraFieldsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ReminderExtraFieldsMedicationIntakeImplCopyWith<$Res> {
  factory _$$ReminderExtraFieldsMedicationIntakeImplCopyWith(
          _$ReminderExtraFieldsMedicationIntakeImpl value,
          $Res Function(_$ReminderExtraFieldsMedicationIntakeImpl) then) =
      __$$ReminderExtraFieldsMedicationIntakeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String drugName, String? notes});
}

/// @nodoc
class __$$ReminderExtraFieldsMedicationIntakeImplCopyWithImpl<$Res>
    extends _$ReminderExtraFieldsCopyWithImpl<$Res,
        _$ReminderExtraFieldsMedicationIntakeImpl>
    implements _$$ReminderExtraFieldsMedicationIntakeImplCopyWith<$Res> {
  __$$ReminderExtraFieldsMedicationIntakeImplCopyWithImpl(
      _$ReminderExtraFieldsMedicationIntakeImpl _value,
      $Res Function(_$ReminderExtraFieldsMedicationIntakeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? drugName = null,
    Object? notes = freezed,
  }) {
    return _then(_$ReminderExtraFieldsMedicationIntakeImpl(
      drugName: null == drugName
          ? _value.drugName
          : drugName // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ReminderExtraFieldsMedicationIntakeImpl
    implements _ReminderExtraFieldsMedicationIntake {
  const _$ReminderExtraFieldsMedicationIntakeImpl(
      {required this.drugName, this.notes, final String? $type})
      : $type = $type ?? 'medicationIntake';

  factory _$ReminderExtraFieldsMedicationIntakeImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ReminderExtraFieldsMedicationIntakeImplFromJson(json);

  @override
  final String drugName;
  @override
  final String? notes;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'ReminderExtraFields.medicationIntake(drugName: $drugName, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderExtraFieldsMedicationIntakeImpl &&
            (identical(other.drugName, drugName) ||
                other.drugName == drugName) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, drugName, notes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReminderExtraFieldsMedicationIntakeImplCopyWith<
          _$ReminderExtraFieldsMedicationIntakeImpl>
      get copyWith => __$$ReminderExtraFieldsMedicationIntakeImplCopyWithImpl<
          _$ReminderExtraFieldsMedicationIntakeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String drugName, String? notes) medicationIntake,
    required TResult Function() bloodPressureMeasurement,
    required TResult Function() fatigueState,
    required TResult Function() recoveryProgress,
    required TResult Function() feeding,
    required TResult Function(String? notes) doctorAppointment,
    required TResult Function() healthQuestionnaire,
  }) {
    return medicationIntake(drugName, notes);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String drugName, String? notes)? medicationIntake,
    TResult? Function()? bloodPressureMeasurement,
    TResult? Function()? fatigueState,
    TResult? Function()? recoveryProgress,
    TResult? Function()? feeding,
    TResult? Function(String? notes)? doctorAppointment,
    TResult? Function()? healthQuestionnaire,
  }) {
    return medicationIntake?.call(drugName, notes);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String drugName, String? notes)? medicationIntake,
    TResult Function()? bloodPressureMeasurement,
    TResult Function()? fatigueState,
    TResult Function()? recoveryProgress,
    TResult Function()? feeding,
    TResult Function(String? notes)? doctorAppointment,
    TResult Function()? healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (medicationIntake != null) {
      return medicationIntake(drugName, notes);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ReminderExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_ReminderExtraFieldsBloodPressure value)
        bloodPressureMeasurement,
    required TResult Function(_ReminderExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_ReminderExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_ReminderExtraFieldsFeeding value) feeding,
    required TResult Function(_ReminderExtraFieldsDoctorAppointment value)
        doctorAppointment,
    required TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return medicationIntake(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult? Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult? Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult? Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return medicationIntake?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (medicationIntake != null) {
      return medicationIntake(this);
    }
    return orElse();
  }
}

abstract class _ReminderExtraFieldsMedicationIntake
    implements ReminderExtraFields, ReminderMedicationIntake {
  const factory _ReminderExtraFieldsMedicationIntake(
      {required final String drugName,
      final String? notes}) = _$ReminderExtraFieldsMedicationIntakeImpl;

  factory _ReminderExtraFieldsMedicationIntake.fromJson(
          Map<String, dynamic> json) =
      _$ReminderExtraFieldsMedicationIntakeImpl.fromJson;

  String get drugName;
  String? get notes;
  @JsonKey(ignore: true)
  _$$ReminderExtraFieldsMedicationIntakeImplCopyWith<
          _$ReminderExtraFieldsMedicationIntakeImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReminderExtraFieldsBloodPressureImplCopyWith<$Res> {
  factory _$$ReminderExtraFieldsBloodPressureImplCopyWith(
          _$ReminderExtraFieldsBloodPressureImpl value,
          $Res Function(_$ReminderExtraFieldsBloodPressureImpl) then) =
      __$$ReminderExtraFieldsBloodPressureImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ReminderExtraFieldsBloodPressureImplCopyWithImpl<$Res>
    extends _$ReminderExtraFieldsCopyWithImpl<$Res,
        _$ReminderExtraFieldsBloodPressureImpl>
    implements _$$ReminderExtraFieldsBloodPressureImplCopyWith<$Res> {
  __$$ReminderExtraFieldsBloodPressureImplCopyWithImpl(
      _$ReminderExtraFieldsBloodPressureImpl _value,
      $Res Function(_$ReminderExtraFieldsBloodPressureImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ReminderExtraFieldsBloodPressureImpl
    implements _ReminderExtraFieldsBloodPressure {
  const _$ReminderExtraFieldsBloodPressureImpl({final String? $type})
      : $type = $type ?? 'bloodPressureMeasurement';

  factory _$ReminderExtraFieldsBloodPressureImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ReminderExtraFieldsBloodPressureImplFromJson(json);

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'ReminderExtraFields.bloodPressureMeasurement()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderExtraFieldsBloodPressureImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String drugName, String? notes) medicationIntake,
    required TResult Function() bloodPressureMeasurement,
    required TResult Function() fatigueState,
    required TResult Function() recoveryProgress,
    required TResult Function() feeding,
    required TResult Function(String? notes) doctorAppointment,
    required TResult Function() healthQuestionnaire,
  }) {
    return bloodPressureMeasurement();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String drugName, String? notes)? medicationIntake,
    TResult? Function()? bloodPressureMeasurement,
    TResult? Function()? fatigueState,
    TResult? Function()? recoveryProgress,
    TResult? Function()? feeding,
    TResult? Function(String? notes)? doctorAppointment,
    TResult? Function()? healthQuestionnaire,
  }) {
    return bloodPressureMeasurement?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String drugName, String? notes)? medicationIntake,
    TResult Function()? bloodPressureMeasurement,
    TResult Function()? fatigueState,
    TResult Function()? recoveryProgress,
    TResult Function()? feeding,
    TResult Function(String? notes)? doctorAppointment,
    TResult Function()? healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (bloodPressureMeasurement != null) {
      return bloodPressureMeasurement();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ReminderExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_ReminderExtraFieldsBloodPressure value)
        bloodPressureMeasurement,
    required TResult Function(_ReminderExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_ReminderExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_ReminderExtraFieldsFeeding value) feeding,
    required TResult Function(_ReminderExtraFieldsDoctorAppointment value)
        doctorAppointment,
    required TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return bloodPressureMeasurement(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult? Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult? Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult? Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return bloodPressureMeasurement?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (bloodPressureMeasurement != null) {
      return bloodPressureMeasurement(this);
    }
    return orElse();
  }
}

abstract class _ReminderExtraFieldsBloodPressure
    implements ReminderExtraFields, ReminderBloodPressure {
  const factory _ReminderExtraFieldsBloodPressure() =
      _$ReminderExtraFieldsBloodPressureImpl;

  factory _ReminderExtraFieldsBloodPressure.fromJson(
          Map<String, dynamic> json) =
      _$ReminderExtraFieldsBloodPressureImpl.fromJson;
}

/// @nodoc
abstract class _$$ReminderExtraFieldsFatigueStateImplCopyWith<$Res> {
  factory _$$ReminderExtraFieldsFatigueStateImplCopyWith(
          _$ReminderExtraFieldsFatigueStateImpl value,
          $Res Function(_$ReminderExtraFieldsFatigueStateImpl) then) =
      __$$ReminderExtraFieldsFatigueStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ReminderExtraFieldsFatigueStateImplCopyWithImpl<$Res>
    extends _$ReminderExtraFieldsCopyWithImpl<$Res,
        _$ReminderExtraFieldsFatigueStateImpl>
    implements _$$ReminderExtraFieldsFatigueStateImplCopyWith<$Res> {
  __$$ReminderExtraFieldsFatigueStateImplCopyWithImpl(
      _$ReminderExtraFieldsFatigueStateImpl _value,
      $Res Function(_$ReminderExtraFieldsFatigueStateImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ReminderExtraFieldsFatigueStateImpl
    implements _ReminderExtraFieldsFatigueState {
  const _$ReminderExtraFieldsFatigueStateImpl({final String? $type})
      : $type = $type ?? 'fatigueState';

  factory _$ReminderExtraFieldsFatigueStateImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ReminderExtraFieldsFatigueStateImplFromJson(json);

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'ReminderExtraFields.fatigueState()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderExtraFieldsFatigueStateImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String drugName, String? notes) medicationIntake,
    required TResult Function() bloodPressureMeasurement,
    required TResult Function() fatigueState,
    required TResult Function() recoveryProgress,
    required TResult Function() feeding,
    required TResult Function(String? notes) doctorAppointment,
    required TResult Function() healthQuestionnaire,
  }) {
    return fatigueState();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String drugName, String? notes)? medicationIntake,
    TResult? Function()? bloodPressureMeasurement,
    TResult? Function()? fatigueState,
    TResult? Function()? recoveryProgress,
    TResult? Function()? feeding,
    TResult? Function(String? notes)? doctorAppointment,
    TResult? Function()? healthQuestionnaire,
  }) {
    return fatigueState?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String drugName, String? notes)? medicationIntake,
    TResult Function()? bloodPressureMeasurement,
    TResult Function()? fatigueState,
    TResult Function()? recoveryProgress,
    TResult Function()? feeding,
    TResult Function(String? notes)? doctorAppointment,
    TResult Function()? healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (fatigueState != null) {
      return fatigueState();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ReminderExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_ReminderExtraFieldsBloodPressure value)
        bloodPressureMeasurement,
    required TResult Function(_ReminderExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_ReminderExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_ReminderExtraFieldsFeeding value) feeding,
    required TResult Function(_ReminderExtraFieldsDoctorAppointment value)
        doctorAppointment,
    required TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return fatigueState(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult? Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult? Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult? Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return fatigueState?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (fatigueState != null) {
      return fatigueState(this);
    }
    return orElse();
  }
}

abstract class _ReminderExtraFieldsFatigueState
    implements ReminderExtraFields, ReminderFatigueState {
  const factory _ReminderExtraFieldsFatigueState() =
      _$ReminderExtraFieldsFatigueStateImpl;

  factory _ReminderExtraFieldsFatigueState.fromJson(Map<String, dynamic> json) =
      _$ReminderExtraFieldsFatigueStateImpl.fromJson;
}

/// @nodoc
abstract class _$$ReminderExtraFieldsRecoveryProgressImplCopyWith<$Res> {
  factory _$$ReminderExtraFieldsRecoveryProgressImplCopyWith(
          _$ReminderExtraFieldsRecoveryProgressImpl value,
          $Res Function(_$ReminderExtraFieldsRecoveryProgressImpl) then) =
      __$$ReminderExtraFieldsRecoveryProgressImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ReminderExtraFieldsRecoveryProgressImplCopyWithImpl<$Res>
    extends _$ReminderExtraFieldsCopyWithImpl<$Res,
        _$ReminderExtraFieldsRecoveryProgressImpl>
    implements _$$ReminderExtraFieldsRecoveryProgressImplCopyWith<$Res> {
  __$$ReminderExtraFieldsRecoveryProgressImplCopyWithImpl(
      _$ReminderExtraFieldsRecoveryProgressImpl _value,
      $Res Function(_$ReminderExtraFieldsRecoveryProgressImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ReminderExtraFieldsRecoveryProgressImpl
    implements _ReminderExtraFieldsRecoveryProgress {
  const _$ReminderExtraFieldsRecoveryProgressImpl({final String? $type})
      : $type = $type ?? 'recoveryProgress';

  factory _$ReminderExtraFieldsRecoveryProgressImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ReminderExtraFieldsRecoveryProgressImplFromJson(json);

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'ReminderExtraFields.recoveryProgress()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderExtraFieldsRecoveryProgressImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String drugName, String? notes) medicationIntake,
    required TResult Function() bloodPressureMeasurement,
    required TResult Function() fatigueState,
    required TResult Function() recoveryProgress,
    required TResult Function() feeding,
    required TResult Function(String? notes) doctorAppointment,
    required TResult Function() healthQuestionnaire,
  }) {
    return recoveryProgress();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String drugName, String? notes)? medicationIntake,
    TResult? Function()? bloodPressureMeasurement,
    TResult? Function()? fatigueState,
    TResult? Function()? recoveryProgress,
    TResult? Function()? feeding,
    TResult? Function(String? notes)? doctorAppointment,
    TResult? Function()? healthQuestionnaire,
  }) {
    return recoveryProgress?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String drugName, String? notes)? medicationIntake,
    TResult Function()? bloodPressureMeasurement,
    TResult Function()? fatigueState,
    TResult Function()? recoveryProgress,
    TResult Function()? feeding,
    TResult Function(String? notes)? doctorAppointment,
    TResult Function()? healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (recoveryProgress != null) {
      return recoveryProgress();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ReminderExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_ReminderExtraFieldsBloodPressure value)
        bloodPressureMeasurement,
    required TResult Function(_ReminderExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_ReminderExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_ReminderExtraFieldsFeeding value) feeding,
    required TResult Function(_ReminderExtraFieldsDoctorAppointment value)
        doctorAppointment,
    required TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return recoveryProgress(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult? Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult? Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult? Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return recoveryProgress?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (recoveryProgress != null) {
      return recoveryProgress(this);
    }
    return orElse();
  }
}

abstract class _ReminderExtraFieldsRecoveryProgress
    implements ReminderExtraFields, ReminderRecoveryProgress {
  const factory _ReminderExtraFieldsRecoveryProgress() =
      _$ReminderExtraFieldsRecoveryProgressImpl;

  factory _ReminderExtraFieldsRecoveryProgress.fromJson(
          Map<String, dynamic> json) =
      _$ReminderExtraFieldsRecoveryProgressImpl.fromJson;
}

/// @nodoc
abstract class _$$ReminderExtraFieldsFeedingImplCopyWith<$Res> {
  factory _$$ReminderExtraFieldsFeedingImplCopyWith(
          _$ReminderExtraFieldsFeedingImpl value,
          $Res Function(_$ReminderExtraFieldsFeedingImpl) then) =
      __$$ReminderExtraFieldsFeedingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ReminderExtraFieldsFeedingImplCopyWithImpl<$Res>
    extends _$ReminderExtraFieldsCopyWithImpl<$Res,
        _$ReminderExtraFieldsFeedingImpl>
    implements _$$ReminderExtraFieldsFeedingImplCopyWith<$Res> {
  __$$ReminderExtraFieldsFeedingImplCopyWithImpl(
      _$ReminderExtraFieldsFeedingImpl _value,
      $Res Function(_$ReminderExtraFieldsFeedingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ReminderExtraFieldsFeedingImpl implements _ReminderExtraFieldsFeeding {
  const _$ReminderExtraFieldsFeedingImpl({final String? $type})
      : $type = $type ?? 'feeding';

  factory _$ReminderExtraFieldsFeedingImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ReminderExtraFieldsFeedingImplFromJson(json);

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'ReminderExtraFields.feeding()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderExtraFieldsFeedingImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String drugName, String? notes) medicationIntake,
    required TResult Function() bloodPressureMeasurement,
    required TResult Function() fatigueState,
    required TResult Function() recoveryProgress,
    required TResult Function() feeding,
    required TResult Function(String? notes) doctorAppointment,
    required TResult Function() healthQuestionnaire,
  }) {
    return feeding();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String drugName, String? notes)? medicationIntake,
    TResult? Function()? bloodPressureMeasurement,
    TResult? Function()? fatigueState,
    TResult? Function()? recoveryProgress,
    TResult? Function()? feeding,
    TResult? Function(String? notes)? doctorAppointment,
    TResult? Function()? healthQuestionnaire,
  }) {
    return feeding?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String drugName, String? notes)? medicationIntake,
    TResult Function()? bloodPressureMeasurement,
    TResult Function()? fatigueState,
    TResult Function()? recoveryProgress,
    TResult Function()? feeding,
    TResult Function(String? notes)? doctorAppointment,
    TResult Function()? healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (feeding != null) {
      return feeding();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ReminderExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_ReminderExtraFieldsBloodPressure value)
        bloodPressureMeasurement,
    required TResult Function(_ReminderExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_ReminderExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_ReminderExtraFieldsFeeding value) feeding,
    required TResult Function(_ReminderExtraFieldsDoctorAppointment value)
        doctorAppointment,
    required TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return feeding(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult? Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult? Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult? Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return feeding?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (feeding != null) {
      return feeding(this);
    }
    return orElse();
  }
}

abstract class _ReminderExtraFieldsFeeding
    implements ReminderExtraFields, ReminderFeeding {
  const factory _ReminderExtraFieldsFeeding() =
      _$ReminderExtraFieldsFeedingImpl;

  factory _ReminderExtraFieldsFeeding.fromJson(Map<String, dynamic> json) =
      _$ReminderExtraFieldsFeedingImpl.fromJson;
}

/// @nodoc
abstract class _$$ReminderExtraFieldsDoctorAppointmentImplCopyWith<$Res> {
  factory _$$ReminderExtraFieldsDoctorAppointmentImplCopyWith(
          _$ReminderExtraFieldsDoctorAppointmentImpl value,
          $Res Function(_$ReminderExtraFieldsDoctorAppointmentImpl) then) =
      __$$ReminderExtraFieldsDoctorAppointmentImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? notes});
}

/// @nodoc
class __$$ReminderExtraFieldsDoctorAppointmentImplCopyWithImpl<$Res>
    extends _$ReminderExtraFieldsCopyWithImpl<$Res,
        _$ReminderExtraFieldsDoctorAppointmentImpl>
    implements _$$ReminderExtraFieldsDoctorAppointmentImplCopyWith<$Res> {
  __$$ReminderExtraFieldsDoctorAppointmentImplCopyWithImpl(
      _$ReminderExtraFieldsDoctorAppointmentImpl _value,
      $Res Function(_$ReminderExtraFieldsDoctorAppointmentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notes = freezed,
  }) {
    return _then(_$ReminderExtraFieldsDoctorAppointmentImpl(
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ReminderExtraFieldsDoctorAppointmentImpl
    implements _ReminderExtraFieldsDoctorAppointment {
  const _$ReminderExtraFieldsDoctorAppointmentImpl(
      {this.notes, final String? $type})
      : $type = $type ?? 'doctorAppointment';

  factory _$ReminderExtraFieldsDoctorAppointmentImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ReminderExtraFieldsDoctorAppointmentImplFromJson(json);

  @override
  final String? notes;

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'ReminderExtraFields.doctorAppointment(notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderExtraFieldsDoctorAppointmentImpl &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, notes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReminderExtraFieldsDoctorAppointmentImplCopyWith<
          _$ReminderExtraFieldsDoctorAppointmentImpl>
      get copyWith => __$$ReminderExtraFieldsDoctorAppointmentImplCopyWithImpl<
          _$ReminderExtraFieldsDoctorAppointmentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String drugName, String? notes) medicationIntake,
    required TResult Function() bloodPressureMeasurement,
    required TResult Function() fatigueState,
    required TResult Function() recoveryProgress,
    required TResult Function() feeding,
    required TResult Function(String? notes) doctorAppointment,
    required TResult Function() healthQuestionnaire,
  }) {
    return doctorAppointment(notes);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String drugName, String? notes)? medicationIntake,
    TResult? Function()? bloodPressureMeasurement,
    TResult? Function()? fatigueState,
    TResult? Function()? recoveryProgress,
    TResult? Function()? feeding,
    TResult? Function(String? notes)? doctorAppointment,
    TResult? Function()? healthQuestionnaire,
  }) {
    return doctorAppointment?.call(notes);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String drugName, String? notes)? medicationIntake,
    TResult Function()? bloodPressureMeasurement,
    TResult Function()? fatigueState,
    TResult Function()? recoveryProgress,
    TResult Function()? feeding,
    TResult Function(String? notes)? doctorAppointment,
    TResult Function()? healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (doctorAppointment != null) {
      return doctorAppointment(notes);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ReminderExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_ReminderExtraFieldsBloodPressure value)
        bloodPressureMeasurement,
    required TResult Function(_ReminderExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_ReminderExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_ReminderExtraFieldsFeeding value) feeding,
    required TResult Function(_ReminderExtraFieldsDoctorAppointment value)
        doctorAppointment,
    required TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return doctorAppointment(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult? Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult? Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult? Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return doctorAppointment?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (doctorAppointment != null) {
      return doctorAppointment(this);
    }
    return orElse();
  }
}

abstract class _ReminderExtraFieldsDoctorAppointment
    implements ReminderExtraFields, ReminderDoctorAppointment {
  const factory _ReminderExtraFieldsDoctorAppointment({final String? notes}) =
      _$ReminderExtraFieldsDoctorAppointmentImpl;

  factory _ReminderExtraFieldsDoctorAppointment.fromJson(
          Map<String, dynamic> json) =
      _$ReminderExtraFieldsDoctorAppointmentImpl.fromJson;

  String? get notes;
  @JsonKey(ignore: true)
  _$$ReminderExtraFieldsDoctorAppointmentImplCopyWith<
          _$ReminderExtraFieldsDoctorAppointmentImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReminderExtraFieldsHealthQuestionnaireImplCopyWith<$Res> {
  factory _$$ReminderExtraFieldsHealthQuestionnaireImplCopyWith(
          _$ReminderExtraFieldsHealthQuestionnaireImpl value,
          $Res Function(_$ReminderExtraFieldsHealthQuestionnaireImpl) then) =
      __$$ReminderExtraFieldsHealthQuestionnaireImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ReminderExtraFieldsHealthQuestionnaireImplCopyWithImpl<$Res>
    extends _$ReminderExtraFieldsCopyWithImpl<$Res,
        _$ReminderExtraFieldsHealthQuestionnaireImpl>
    implements _$$ReminderExtraFieldsHealthQuestionnaireImplCopyWith<$Res> {
  __$$ReminderExtraFieldsHealthQuestionnaireImplCopyWithImpl(
      _$ReminderExtraFieldsHealthQuestionnaireImpl _value,
      $Res Function(_$ReminderExtraFieldsHealthQuestionnaireImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ReminderExtraFieldsHealthQuestionnaireImpl
    implements _ReminderExtraFieldsHealthQuestionnaire {
  const _$ReminderExtraFieldsHealthQuestionnaireImpl({final String? $type})
      : $type = $type ?? 'healthQuestionnaire';

  factory _$ReminderExtraFieldsHealthQuestionnaireImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ReminderExtraFieldsHealthQuestionnaireImplFromJson(json);

  @JsonKey(name: 'category')
  final String $type;

  @override
  String toString() {
    return 'ReminderExtraFields.healthQuestionnaire()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderExtraFieldsHealthQuestionnaireImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String drugName, String? notes) medicationIntake,
    required TResult Function() bloodPressureMeasurement,
    required TResult Function() fatigueState,
    required TResult Function() recoveryProgress,
    required TResult Function() feeding,
    required TResult Function(String? notes) doctorAppointment,
    required TResult Function() healthQuestionnaire,
  }) {
    return healthQuestionnaire();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String drugName, String? notes)? medicationIntake,
    TResult? Function()? bloodPressureMeasurement,
    TResult? Function()? fatigueState,
    TResult? Function()? recoveryProgress,
    TResult? Function()? feeding,
    TResult? Function(String? notes)? doctorAppointment,
    TResult? Function()? healthQuestionnaire,
  }) {
    return healthQuestionnaire?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String drugName, String? notes)? medicationIntake,
    TResult Function()? bloodPressureMeasurement,
    TResult Function()? fatigueState,
    TResult Function()? recoveryProgress,
    TResult Function()? feeding,
    TResult Function(String? notes)? doctorAppointment,
    TResult Function()? healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (healthQuestionnaire != null) {
      return healthQuestionnaire();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ReminderExtraFieldsMedicationIntake value)
        medicationIntake,
    required TResult Function(_ReminderExtraFieldsBloodPressure value)
        bloodPressureMeasurement,
    required TResult Function(_ReminderExtraFieldsFatigueState value)
        fatigueState,
    required TResult Function(_ReminderExtraFieldsRecoveryProgress value)
        recoveryProgress,
    required TResult Function(_ReminderExtraFieldsFeeding value) feeding,
    required TResult Function(_ReminderExtraFieldsDoctorAppointment value)
        doctorAppointment,
    required TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)
        healthQuestionnaire,
  }) {
    return healthQuestionnaire(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult? Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult? Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult? Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult? Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult? Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult? Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
  }) {
    return healthQuestionnaire?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ReminderExtraFieldsMedicationIntake value)?
        medicationIntake,
    TResult Function(_ReminderExtraFieldsBloodPressure value)?
        bloodPressureMeasurement,
    TResult Function(_ReminderExtraFieldsFatigueState value)? fatigueState,
    TResult Function(_ReminderExtraFieldsRecoveryProgress value)?
        recoveryProgress,
    TResult Function(_ReminderExtraFieldsFeeding value)? feeding,
    TResult Function(_ReminderExtraFieldsDoctorAppointment value)?
        doctorAppointment,
    TResult Function(_ReminderExtraFieldsHealthQuestionnaire value)?
        healthQuestionnaire,
    required TResult orElse(),
  }) {
    if (healthQuestionnaire != null) {
      return healthQuestionnaire(this);
    }
    return orElse();
  }
}

abstract class _ReminderExtraFieldsHealthQuestionnaire
    implements ReminderExtraFields, ReminderHealthQuestionnaire {
  const factory _ReminderExtraFieldsHealthQuestionnaire() =
      _$ReminderExtraFieldsHealthQuestionnaireImpl;

  factory _ReminderExtraFieldsHealthQuestionnaire.fromJson(
          Map<String, dynamic> json) =
      _$ReminderExtraFieldsHealthQuestionnaireImpl.fromJson;
}
