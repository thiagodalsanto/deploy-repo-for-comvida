part of 'goals_list_bloc.dart';

@immutable
abstract class GoalsListState extends Equatable {
  const GoalsListState();

  @override
  List<Object?> get props => [];
}

@immutable
class GoalsListInitial extends GoalsListState {}

@immutable
class GoalsListLoading extends GoalsListState {}

@immutable
class GoalsListLoadingMore extends GoalsListState {}

@immutable
class GoalsListRefreshing extends GoalsListState {}

@immutable
class GoalsListLoaded extends GoalsListState {
  const GoalsListLoaded({
    required this.data,
  });

  final List<GoalSummary> data;

  @override
  List<Object?> get props => [data];
}

@immutable
class GoalsListError extends GoalsListState {}
