part of 'goals_motivations_list_bloc.dart';

@immutable
abstract class GoalsMotivationsListEvent extends Equatable {
  const GoalsMotivationsListEvent({required this.goalId});

  final String goalId;

  @override
  List<Object?> get props => [goalId];
}

@immutable
class GoalsMotivationsListFetchEvent extends GoalsMotivationsListEvent {
  const GoalsMotivationsListFetchEvent({required super.goalId});
}

@immutable
class GoalsMotivationsListFetchMoreEvent extends GoalsMotivationsListEvent {
  const GoalsMotivationsListFetchMoreEvent({required super.goalId});
}

@immutable
class GoalsMotivationsListRefreshEvent extends GoalsMotivationsListEvent {
  const GoalsMotivationsListRefreshEvent({required super.goalId});
}
