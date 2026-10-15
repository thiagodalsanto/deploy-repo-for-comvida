part of 'goals_details_cubit.dart';

@immutable
abstract class GoalsDetailsState extends Equatable {
  const GoalsDetailsState({
    this.data,
  });

  final Goal? data;

  @override
  List<Object?> get props => [data];
}

@immutable
class GoalsDetailsInitial extends GoalsDetailsState {}

@immutable
class GoalsDetailsLoading extends GoalsDetailsState {}

@immutable
class GoalsDetailsLoaded extends GoalsDetailsState {
  const GoalsDetailsLoaded({required super.data});
}

@immutable
class GoalsDetailsError extends GoalsDetailsState {}
