// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_reminder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CreateReminder {
  Set<ReminderWeekday> get weekdays => throw _privateConstructorUsedError;
  Set<int> get time => throw _privateConstructorUsedError;
  CreateUpdateReminderExtraFields get extraFields =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateReminderCopyWith<CreateReminder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateReminderCopyWith<$Res> {
  factory $CreateReminderCopyWith(
          CreateReminder value, $Res Function(CreateReminder) then) =
      _$CreateReminderCopyWithImpl<$Res, CreateReminder>;
  @useResult
  $Res call(
      {Set<ReminderWeekday> weekdays,
      Set<int> time,
      CreateUpdateReminderExtraFields extraFields});

  $CreateUpdateReminderExtraFieldsCopyWith<$Res> get extraFields;
}

/// @nodoc
class _$CreateReminderCopyWithImpl<$Res, $Val extends CreateReminder>
    implements $CreateReminderCopyWith<$Res> {
  _$CreateReminderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekdays = null,
    Object? time = null,
    Object? extraFields = null,
  }) {
    return _then(_value.copyWith(
      weekdays: null == weekdays
          ? _value.weekdays
          : weekdays // ignore: cast_nullable_to_non_nullable
              as Set<ReminderWeekday>,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as Set<int>,
      extraFields: null == extraFields
          ? _value.extraFields
          : extraFields // ignore: cast_nullable_to_non_nullable
              as CreateUpdateReminderExtraFields,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CreateUpdateReminderExtraFieldsCopyWith<$Res> get extraFields {
    return $CreateUpdateReminderExtraFieldsCopyWith<$Res>(_value.extraFields,
        (value) {
      return _then(_value.copyWith(extraFields: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreateReminderImplCopyWith<$Res>
    implements $CreateReminderCopyWith<$Res> {
  factory _$$CreateReminderImplCopyWith(_$CreateReminderImpl value,
          $Res Function(_$CreateReminderImpl) then) =
      __$$CreateReminderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Set<ReminderWeekday> weekdays,
      Set<int> time,
      CreateUpdateReminderExtraFields extraFields});

  @override
  $CreateUpdateReminderExtraFieldsCopyWith<$Res> get extraFields;
}

/// @nodoc
class __$$CreateReminderImplCopyWithImpl<$Res>
    extends _$CreateReminderCopyWithImpl<$Res, _$CreateReminderImpl>
    implements _$$CreateReminderImplCopyWith<$Res> {
  __$$CreateReminderImplCopyWithImpl(
      _$CreateReminderImpl _value, $Res Function(_$CreateReminderImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekdays = null,
    Object? time = null,
    Object? extraFields = null,
  }) {
    return _then(_$CreateReminderImpl(
      weekdays: null == weekdays
          ? _value._weekdays
          : weekdays // ignore: cast_nullable_to_non_nullable
              as Set<ReminderWeekday>,
      time: null == time
          ? _value._time
          : time // ignore: cast_nullable_to_non_nullable
              as Set<int>,
      extraFields: null == extraFields
          ? _value.extraFields
          : extraFields // ignore: cast_nullable_to_non_nullable
              as CreateUpdateReminderExtraFields,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
    explicitToJson: true)
class _$CreateReminderImpl implements _CreateReminder {
  const _$CreateReminderImpl(
      {required final Set<ReminderWeekday> weekdays,
      required final Set<int> time,
      required this.extraFields})
      : _weekdays = weekdays,
        _time = time;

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
  final CreateUpdateReminderExtraFields extraFields;

  @override
  String toString() {
    return 'CreateReminder(weekdays: $weekdays, time: $time, extraFields: $extraFields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateReminderImpl &&
            const DeepCollectionEquality().equals(other._weekdays, _weekdays) &&
            const DeepCollectionEquality().equals(other._time, _time) &&
            (identical(other.extraFields, extraFields) ||
                other.extraFields == extraFields));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_weekdays),
      const DeepCollectionEquality().hash(_time),
      extraFields);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateReminderImplCopyWith<_$CreateReminderImpl> get copyWith =>
      __$$CreateReminderImplCopyWithImpl<_$CreateReminderImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateReminderImplToJson(
      this,
    );
  }
}

abstract class _CreateReminder implements CreateReminder {
  const factory _CreateReminder(
          {required final Set<ReminderWeekday> weekdays,
          required final Set<int> time,
          required final CreateUpdateReminderExtraFields extraFields}) =
      _$CreateReminderImpl;

  @override
  Set<ReminderWeekday> get weekdays;
  @override
  Set<int> get time;
  @override
  CreateUpdateReminderExtraFields get extraFields;
  @override
  @JsonKey(ignore: true)
  _$$CreateReminderImplCopyWith<_$CreateReminderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
