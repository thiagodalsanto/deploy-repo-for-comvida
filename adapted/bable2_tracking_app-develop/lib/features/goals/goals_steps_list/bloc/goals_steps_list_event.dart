part of 'goals_steps_list_bloc.dart';

@immutable
abstract class GoalsStepsListEvent extends Equatable {
  const GoalsStepsListEvent({required this.goalId});

  final String goalId;

  @override
  List<Object?> get props => [goalId];
}

@immutable
class GoalsStepsListFetchEvent extends GoalsStepsListEvent {
  const GoalsStepsListFetchEvent({required super.goalId});
}

@immutable
class GoalsStepsListFetchMoreEvent extends GoalsStepsListEvent {
  const GoalsStepsListFetchMoreEvent({required super.goalId});
}

@immutable
class GoalsStepsListRefreshEvent extends GoalsStepsListEvent {
  const GoalsStepsListRefreshEvent({required super.goalId});
}
