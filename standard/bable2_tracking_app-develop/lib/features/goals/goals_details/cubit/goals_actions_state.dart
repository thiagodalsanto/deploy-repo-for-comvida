part of 'goals_actions_cubit.dart';

@immutable
abstract class GoalsActionsState extends Equatable {
  const GoalsActionsState();

  @override
  List<Object> get props => [];
}

@immutable
class GoalsActionsInitial extends GoalsActionsState {}

@immutable
class GoalsActionsLoading extends GoalsActionsState {}

@immutable
class GoalsActionsDeleteSuccess extends GoalsActionsState {}

@immutable
class GoalsActionsNextStepSuccess extends GoalsActionsState {}

@immutable
class GoalsActionsError extends GoalsActionsState {}
