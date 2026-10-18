part of 'goals_steps_actions_cubit.dart';

@immutable
abstract class GoalsStepsActionsState extends Equatable {
  const GoalsStepsActionsState();

  @override
  List<Object> get props => [];
}

@immutable
class GoalsStepsActionsInitial extends GoalsStepsActionsState {}

@immutable
class GoalsStepsActionsLoading extends GoalsStepsActionsState {}

@immutable
class GoalsStepsActionsDeleteSuccess extends GoalsStepsActionsState {}

@immutable
class GoalsStepsActionsCreateDiaryEntrySuccess extends GoalsStepsActionsState {}

@immutable
class GoalsStepsActionsStepUpSuccess extends GoalsStepsActionsState {}

@immutable
class GoalsStepsActionsStepDownSuccess extends GoalsStepsActionsState {}

@immutable
class GoalsStepsActionsError extends GoalsStepsActionsState {}
