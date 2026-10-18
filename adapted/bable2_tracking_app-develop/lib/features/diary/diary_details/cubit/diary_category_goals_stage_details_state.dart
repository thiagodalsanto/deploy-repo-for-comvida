part of 'diary_category_goals_stage_details_cubit.dart';

@immutable
abstract class DiaryCategoryGoalsStageDetailsState extends Equatable {
  const DiaryCategoryGoalsStageDetailsState({this.goalData, this.goalStepData});

  final Goal? goalData;
  final GoalStep? goalStepData;

  @override
  List<Object?> get props => [goalData, goalStepData];
}

@immutable
class DiaryCategoryGoalsStageDetailsInitial
    extends DiaryCategoryGoalsStageDetailsState {}

@immutable
class DiaryCategoryGoalsStageDetailsLoading
    extends DiaryCategoryGoalsStageDetailsState {}

@immutable
class DiaryCategoryGoalsStageDetailsLoaded
    extends DiaryCategoryGoalsStageDetailsState {
  const DiaryCategoryGoalsStageDetailsLoaded({
    required super.goalData,
    required super.goalStepData,
  });
}

@immutable
class DiaryCategoryGoalsStageDetailsError
    extends DiaryCategoryGoalsStageDetailsState {}
