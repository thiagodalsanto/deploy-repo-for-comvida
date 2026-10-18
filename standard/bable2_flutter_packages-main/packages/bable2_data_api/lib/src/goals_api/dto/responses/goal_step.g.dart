// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_step.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GoalStepImpl _$$GoalStepImplFromJson(Map<String, dynamic> json) =>
    _$GoalStepImpl(
      id: json['id'] as String,
      step: json['step'] as int,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      started: json['started'] as bool,
      finished: json['finished'] as bool,
      isFirstStep: json['is_first_step'] as bool,
      isLastStep: json['is_last_step'] as bool,
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      finishedAt: json['finished_at'] == null
          ? null
          : DateTime.parse(json['finished_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );
