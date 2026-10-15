part of 'goals_steps_list_bloc.dart';

@immutable
abstract class GoalsStepsListState extends Equatable {
  const GoalsStepsListState();

  @override
  List<Object?> get props => [];
}

@immutable
class GoalsStepsListInitial extends GoalsStepsListState {}

@immutable
class GoalsStepsListLoading extends GoalsStepsListState {}

@immutable
class GoalsStepsListLoadingMore extends GoalsStepsListState {}

@immutable
class GoalsStepsListRefreshing extends GoalsStepsListState {}

@immutable
class GoalsStepsListLoaded extends GoalsStepsListState {
  const GoalsStepsListLoaded({
    required this.data,
  });

  final List<GoalStepSummary> data;

  @override
  List<Object?> get props => [data];
}

@immutable
class GoalsStepsListError extends GoalsStepsListState {}
