part of 'goals_steps_details_cubit.dart';

@immutable
abstract class GoalsStepsDetailsState extends Equatable {
  const GoalsStepsDetailsState({
    this.data,
  });

  final GoalStep? data;

  @override
  List<Object?> get props => [data];
}

@immutable
class GoalsStepsDetailsInitial extends GoalsStepsDetailsState {}

@immutable
class GoalsStepsDetailsLoading extends GoalsStepsDetailsState {}

@immutable
class GoalsStepsDetailsLoaded extends GoalsStepsDetailsState {
  const GoalsStepsDetailsLoaded({required super.data});
}

@immutable
class GoalsStepsDetailsError extends GoalsStepsDetailsState {}
