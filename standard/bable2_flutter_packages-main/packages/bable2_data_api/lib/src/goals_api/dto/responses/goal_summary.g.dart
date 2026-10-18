// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GoalSummaryImpl _$$GoalSummaryImplFromJson(Map<String, dynamic> json) =>
    _$GoalSummaryImpl(
      id: json['id'] as String,
      goal: json['goal'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      finishedAt: json['finished_at'] == null
          ? null
          : DateTime.parse(json['finished_at'] as String),
    );
