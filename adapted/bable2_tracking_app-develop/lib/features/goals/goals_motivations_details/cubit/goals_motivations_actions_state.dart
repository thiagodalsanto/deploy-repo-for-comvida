part of 'goals_motivations_actions_cubit.dart';

@immutable
abstract class GoalsMotivationsActionsState extends Equatable {
  const GoalsMotivationsActionsState();

  @override
  List<Object> get props => [];
}

@immutable
class GoalsMotivationsActionsInitial extends GoalsMotivationsActionsState {}

@immutable
class GoalsMotivationsActionsLoading extends GoalsMotivationsActionsState {}

@immutable
class GoalsMotivationsActionsDeleteSuccess
    extends GoalsMotivationsActionsState {}

@immutable
class GoalsMotivationsActionsError extends GoalsMotivationsActionsState {}
