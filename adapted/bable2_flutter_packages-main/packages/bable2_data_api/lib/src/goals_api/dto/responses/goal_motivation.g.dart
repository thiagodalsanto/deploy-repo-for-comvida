// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_motivation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GoalMotivationImpl _$$GoalMotivationImplFromJson(Map<String, dynamic> json) =>
    _$GoalMotivationImpl(
      id: json['id'] as String,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );
