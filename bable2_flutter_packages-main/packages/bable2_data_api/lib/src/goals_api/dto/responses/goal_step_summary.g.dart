// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_step_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GoalStepSummaryImpl _$$GoalStepSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$GoalStepSummaryImpl(
      id: json['id'] as String,
      step: json['step'] as int,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      started: json['started'] as bool,
      finished: json['finished'] as bool,
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      finishedAt: json['finished_at'] == null
          ? null
          : DateTime.parse(json['finished_at'] as String),
    );
