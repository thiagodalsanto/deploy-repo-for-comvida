part of 'goals_motivations_details_cubit.dart';

@immutable
abstract class GoalsMotivationsDetailsState extends Equatable {
  const GoalsMotivationsDetailsState({
    this.data,
  });

  final GoalMotivation? data;

  @override
  List<Object?> get props => [data];
}

@immutable
class GoalsMotivationsDetailsInitial extends GoalsMotivationsDetailsState {}

@immutable
class GoalsMotivationsDetailsLoading extends GoalsMotivationsDetailsState {}

@immutable
class GoalsMotivationsDetailsLoaded extends GoalsMotivationsDetailsState {
  const GoalsMotivationsDetailsLoaded({required super.data});
}

@immutable
class GoalsMotivationsDetailsError extends GoalsMotivationsDetailsState {}
