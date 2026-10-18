part of 'goals_motivations_list_bloc.dart';

@immutable
abstract class GoalsMotivationsListState extends Equatable {
  const GoalsMotivationsListState();

  @override
  List<Object?> get props => [];
}

@immutable
class GoalsMotivationsListInitial extends GoalsMotivationsListState {}

@immutable
class GoalsMotivationsListLoading extends GoalsMotivationsListState {}

@immutable
class GoalsMotivationsListLoadingMore extends GoalsMotivationsListState {}

@immutable
class GoalsMotivationsListRefreshing extends GoalsMotivationsListState {}

@immutable
class GoalsMotivationsListLoaded extends GoalsMotivationsListState {
  const GoalsMotivationsListLoaded({
    required this.data,
  });

  final List<GoalMotivationSummary> data;

  @override
  List<Object?> get props => [data];
}

@immutable
class GoalsMotivationsListError extends GoalsMotivationsListState {}
