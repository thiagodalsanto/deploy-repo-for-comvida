part of 'progress_overview_cubit.dart';

@immutable
abstract class ProgressOverviewState extends Equatable {
  const ProgressOverviewState();

  @override
  List<Object?> get props => [];
}

@immutable
class ProgressOverviewInitial extends ProgressOverviewState {}

@immutable
class ProgressOverviewLoading extends ProgressOverviewState {}

@immutable
class ProgressOverviewLoaded extends ProgressOverviewState {
  const ProgressOverviewLoaded({
    required this.data,
  });

  final ProgressOverview data;

  @override
  List<Object?> get props => [data];
}

@immutable
class ProgressOverviewError extends ProgressOverviewState {}
