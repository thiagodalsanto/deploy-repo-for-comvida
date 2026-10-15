part of 'goals_create_edit_cubit.dart';

@immutable
abstract class GoalsCreateEditState extends Equatable {
  const GoalsCreateEditState({
    this.isNewEntry = true,
    this.goal,
  });

  final bool isNewEntry;
  final Goal? goal;

  @override
  List<Object?> get props => [isNewEntry, goal];
}

@immutable
class GoalsCreateEditInitial extends GoalsCreateEditState {}

@immutable
class GoalsCreateEditLoading extends GoalsCreateEditState {
  const GoalsCreateEditLoading({
    super.isNewEntry,
    super.goal,
  });
}

@immutable
class GoalsCreateEditReady extends GoalsCreateEditState {
  const GoalsCreateEditReady({
    super.isNewEntry,
    super.goal,
  });
}

@immutable
class GoalsCreateEditSubmitting extends GoalsCreateEditState {
  const GoalsCreateEditSubmitting({
    super.isNewEntry,
    super.goal,
  });
}

@immutable
class GoalsCreateEditSuccess extends GoalsCreateEditState {
  const GoalsCreateEditSuccess({
    super.isNewEntry,
    super.goal,
  });
}

@immutable
class GoalsCreateEditError extends GoalsCreateEditState {
  const GoalsCreateEditError({
    super.isNewEntry,
    super.goal,
  });
}
