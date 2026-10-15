part of 'goals_steps_create_edit_cubit.dart';

@immutable
abstract class GoalsStepsCreateEditState extends Equatable {
  const GoalsStepsCreateEditState({
    this.isNewEntry = true,
    this.goalStep,
  });

  final bool isNewEntry;
  final GoalStep? goalStep;

  @override
  List<Object?> get props => [isNewEntry, goalStep];
}

@immutable
class GoalsStepsCreateEditInitial extends GoalsStepsCreateEditState {}

@immutable
class GoalsStepsCreateEditLoading extends GoalsStepsCreateEditState {
  const GoalsStepsCreateEditLoading({
    super.isNewEntry,
    super.goalStep,
  });
}

@immutable
class GoalsStepsCreateEditReady extends GoalsStepsCreateEditState {
  const GoalsStepsCreateEditReady({
    super.isNewEntry,
    super.goalStep,
  });
}

@immutable
class GoalsStepsCreateEditSubmitting extends GoalsStepsCreateEditState {
  const GoalsStepsCreateEditSubmitting({
    super.isNewEntry,
    super.goalStep,
  });
}

@immutable
class GoalsStepsCreateEditSuccess extends GoalsStepsCreateEditState {
  const GoalsStepsCreateEditSuccess({
    super.isNewEntry,
    super.goalStep,
  });
}

@immutable
class GoalsStepsCreateEditError extends GoalsStepsCreateEditState {
  const GoalsStepsCreateEditError({
    super.isNewEntry,
    super.goalStep,
  });
}
