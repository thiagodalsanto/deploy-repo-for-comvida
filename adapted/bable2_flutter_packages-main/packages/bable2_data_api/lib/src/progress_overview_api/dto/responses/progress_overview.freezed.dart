// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

ProgressOverview _$ProgressOverviewFromJson(Map<String, dynamic> json) {
  return _ProgressOverview.fromJson(json);
}

/// @nodoc
mixin _$ProgressOverview {
  int get totalGoals => throw _privateConstructorUsedError;
  int get activeGoals => throw _privateConstructorUsedError;
  int get achievedGoals => throw _privateConstructorUsedError;
  int get totalReminders => throw _privateConstructorUsedError;
  int get monthDiaryEntries => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ProgressOverviewCopyWith<ProgressOverview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgressOverviewCopyWith<$Res> {
  factory $ProgressOverviewCopyWith(
          ProgressOverview value, $Res Function(ProgressOverview) then) =
      _$ProgressOverviewCopyWithImpl<$Res, ProgressOverview>;
  @useResult
  $Res call(
      {int totalGoals,
      int activeGoals,
      int achievedGoals,
      int totalReminders,
      int monthDiaryEntries});
}

/// @nodoc
class _$ProgressOverviewCopyWithImpl<$Res, $Val extends ProgressOverview>
    implements $ProgressOverviewCopyWith<$Res> {
  _$ProgressOverviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalGoals = null,
    Object? activeGoals = null,
    Object? achievedGoals = null,
    Object? totalReminders = null,
    Object? monthDiaryEntries = null,
  }) {
    return _then(_value.copyWith(
      totalGoals: null == totalGoals
          ? _value.totalGoals
          : totalGoals // ignore: cast_nullable_to_non_nullable
              as int,
      activeGoals: null == activeGoals
          ? _value.activeGoals
          : activeGoals // ignore: cast_nullable_to_non_nullable
              as int,
      achievedGoals: null == achievedGoals
          ? _value.achievedGoals
          : achievedGoals // ignore: cast_nullable_to_non_nullable
              as int,
      totalReminders: null == totalReminders
          ? _value.totalReminders
          : totalReminders // ignore: cast_nullable_to_non_nullable
              as int,
      monthDiaryEntries: null == monthDiaryEntries
          ? _value.monthDiaryEntries
          : monthDiaryEntries // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProgressOverviewImplCopyWith<$Res>
    implements $ProgressOverviewCopyWith<$Res> {
  factory _$$ProgressOverviewImplCopyWith(_$ProgressOverviewImpl value,
          $Res Function(_$ProgressOverviewImpl) then) =
      __$$ProgressOverviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalGoals,
      int activeGoals,
      int achievedGoals,
      int totalReminders,
      int monthDiaryEntries});
}

/// @nodoc
class __$$ProgressOverviewImplCopyWithImpl<$Res>
    extends _$ProgressOverviewCopyWithImpl<$Res, _$ProgressOverviewImpl>
    implements _$$ProgressOverviewImplCopyWith<$Res> {
  __$$ProgressOverviewImplCopyWithImpl(_$ProgressOverviewImpl _value,
      $Res Function(_$ProgressOverviewImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalGoals = null,
    Object? activeGoals = null,
    Object? achievedGoals = null,
    Object? totalReminders = null,
    Object? monthDiaryEntries = null,
  }) {
    return _then(_$ProgressOverviewImpl(
      totalGoals: null == totalGoals
          ? _value.totalGoals
          : totalGoals // ignore: cast_nullable_to_non_nullable
              as int,
      activeGoals: null == activeGoals
          ? _value.activeGoals
          : activeGoals // ignore: cast_nullable_to_non_nullable
              as int,
      achievedGoals: null == achievedGoals
          ? _value.achievedGoals
          : achievedGoals // ignore: cast_nullable_to_non_nullable
              as int,
      totalReminders: null == totalReminders
          ? _value.totalReminders
          : totalReminders // ignore: cast_nullable_to_non_nullable
              as int,
      monthDiaryEntries: null == monthDiaryEntries
          ? _value.monthDiaryEntries
          : monthDiaryEntries // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class _$ProgressOverviewImpl implements _ProgressOverview {
  const _$ProgressOverviewImpl(
      {required this.totalGoals,
      required this.activeGoals,
      required this.achievedGoals,
      required this.totalReminders,
      required this.monthDiaryEntries});

  factory _$ProgressOverviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgressOverviewImplFromJson(json);

  @override
  final int totalGoals;
  @override
  final int activeGoals;
  @override
  final int achievedGoals;
  @override
  final int totalReminders;
  @override
  final int monthDiaryEntries;

  @override
  String toString() {
    return 'ProgressOverview(totalGoals: $totalGoals, activeGoals: $activeGoals, achievedGoals: $achievedGoals, totalReminders: $totalReminders, monthDiaryEntries: $monthDiaryEntries)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgressOverviewImpl &&
            (identical(other.totalGoals, totalGoals) ||
                other.totalGoals == totalGoals) &&
            (identical(other.activeGoals, activeGoals) ||
                other.activeGoals == activeGoals) &&
            (identical(other.achievedGoals, achievedGoals) ||
                other.achievedGoals == achievedGoals) &&
            (identical(other.totalReminders, totalReminders) ||
                other.totalReminders == totalReminders) &&
            (identical(other.monthDiaryEntries, monthDiaryEntries) ||
                other.monthDiaryEntries == monthDiaryEntries));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, totalGoals, activeGoals,
      achievedGoals, totalReminders, monthDiaryEntries);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgressOverviewImplCopyWith<_$ProgressOverviewImpl> get copyWith =>
      __$$ProgressOverviewImplCopyWithImpl<_$ProgressOverviewImpl>(
          this, _$identity);
}

abstract class _ProgressOverview implements ProgressOverview {
  const factory _ProgressOverview(
      {required final int totalGoals,
      required final int activeGoals,
      required final int achievedGoals,
      required final int totalReminders,
      required final int monthDiaryEntries}) = _$ProgressOverviewImpl;

  factory _ProgressOverview.fromJson(Map<String, dynamic> json) =
      _$ProgressOverviewImpl.fromJson;

  @override
  int get totalGoals;
  @override
  int get activeGoals;
  @override
  int get achievedGoals;
  @override
  int get totalReminders;
  @override
  int get monthDiaryEntries;
  @override
  @JsonKey(ignore: true)
  _$$ProgressOverviewImplCopyWith<_$ProgressOverviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
