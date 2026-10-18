// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

ReminderEvent _$ReminderEventFromJson(Map<String, dynamic> json) {
  return _ReminderEvent.fromJson(json);
}

/// @nodoc
mixin _$ReminderEvent {
  String get id => throw _privateConstructorUsedError;
  ReminderCategory get category => throw _privateConstructorUsedError;
  Set<ReminderWeekday> get weekdays => throw _privateConstructorUsedError;
  Set<int> get time => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ReminderEventCopyWith<ReminderEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReminderEventCopyWith<$Res> {
  factory $ReminderEventCopyWith(
          ReminderEvent value, $Res Function(ReminderEvent) then) =
      _$ReminderEventCopyWithImpl<$Res, ReminderEvent>;
  @useResult
  $Res call(
      {String id,
      ReminderCategory category,
      Set<ReminderWeekday> weekdays,
      Set<int> time,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$ReminderEventCopyWithImpl<$Res, $Val extends ReminderEvent>
    implements $ReminderEventCopyWith<$Res> {
  _$ReminderEventCopyWithImpl(this._value, this._then);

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
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReminderEventImplCopyWith<$Res>
    implements $ReminderEventCopyWith<$Res> {
  factory _$$ReminderEventImplCopyWith(
          _$ReminderEventImpl value, $Res Function(_$ReminderEventImpl) then) =
      __$$ReminderEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      ReminderCategory category,
      Set<ReminderWeekday> weekdays,
      Set<int> time,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$ReminderEventImplCopyWithImpl<$Res>
    extends _$ReminderEventCopyWithImpl<$Res, _$ReminderEventImpl>
    implements _$$ReminderEventImplCopyWith<$Res> {
  __$$ReminderEventImplCopyWithImpl(
      _$ReminderEventImpl _value, $Res Function(_$ReminderEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? weekdays = null,
    Object? time = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ReminderEventImpl(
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
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ReminderEventImpl implements _ReminderEvent {
  const _$ReminderEventImpl(
      {required this.id,
      required this.category,
      required final Set<ReminderWeekday> weekdays,
      required final Set<int> time,
      required this.createdAt,
      this.updatedAt})
      : _weekdays = weekdays,
        _time = time;

  factory _$ReminderEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReminderEventImplFromJson(json);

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
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ReminderEvent(id: $id, category: $category, weekdays: $weekdays, time: $time, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._weekdays, _weekdays) &&
            const DeepCollectionEquality().equals(other._time, _time) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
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
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReminderEventImplCopyWith<_$ReminderEventImpl> get copyWith =>
      __$$ReminderEventImplCopyWithImpl<_$ReminderEventImpl>(this, _$identity);
}

abstract class _ReminderEvent implements ReminderEvent {
  const factory _ReminderEvent(
      {required final String id,
      required final ReminderCategory category,
      required final Set<ReminderWeekday> weekdays,
      required final Set<int> time,
      required final DateTime createdAt,
      final DateTime? updatedAt}) = _$ReminderEventImpl;

  factory _ReminderEvent.fromJson(Map<String, dynamic> json) =
      _$ReminderEventImpl.fromJson;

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
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ReminderEventImplCopyWith<_$ReminderEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
