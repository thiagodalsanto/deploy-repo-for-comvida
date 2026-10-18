part of 'goals_list_bloc.dart';

@immutable
abstract class GoalsListEvent extends Equatable {
  const GoalsListEvent();

  @override
  List<Object?> get props => [];
}

@immutable
class GoalsListFetchEvent extends GoalsListEvent {}

@immutable
class GoalsListFetchMoreEvent extends GoalsListEvent {}

@immutable
class GoalsListRefreshEvent extends GoalsListEvent {}
