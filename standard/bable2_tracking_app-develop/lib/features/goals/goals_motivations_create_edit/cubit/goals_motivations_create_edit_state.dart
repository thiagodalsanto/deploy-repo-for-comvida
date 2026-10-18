part of 'goals_motivations_create_edit_cubit.dart';

@immutable
abstract class GoalsMotivationsCreateEditState extends Equatable {
  const GoalsMotivationsCreateEditState({
    this.isNewEntry = true,
    this.goalMotivation,
  });

  final bool isNewEntry;
  final GoalMotivation? goalMotivation;

  @override
  List<Object?> get props => [isNewEntry, goalMotivation];
}

@immutable
class GoalsMotivationsCreateEditInitial
    extends GoalsMotivationsCreateEditState {}

@immutable
class GoalsMotivationsCreateEditLoading
    extends GoalsMotivationsCreateEditState {
  const GoalsMotivationsCreateEditLoading({
    super.isNewEntry,
    super.goalMotivation,
  });
}

@immutable
class GoalsMotivationsCreateEditReady extends GoalsMotivationsCreateEditState {
  const GoalsMotivationsCreateEditReady({
    super.isNewEntry,
    super.goalMotivation,
  });
}

@immutable
class GoalsMotivationsCreateEditSubmitting
    extends GoalsMotivationsCreateEditState {
  const GoalsMotivationsCreateEditSubmitting({
    super.isNewEntry,
    super.goalMotivation,
  });
}

@immutable
class GoalsMotivationsCreateEditSuccess
    extends GoalsMotivationsCreateEditState {
  const GoalsMotivationsCreateEditSuccess({
    super.isNewEntry,
    super.goalMotivation,
  });
}

@immutable
class GoalsMotivationsCreateEditError extends GoalsMotivationsCreateEditState {
  const GoalsMotivationsCreateEditError({
    super.isNewEntry,
    super.goalMotivation,
  });
}
