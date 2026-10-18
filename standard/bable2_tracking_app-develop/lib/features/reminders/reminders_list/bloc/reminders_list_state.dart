part of 'reminders_list_bloc.dart';

@immutable
abstract class RemindersListState extends Equatable {
  const RemindersListState();

  @override
  List<Object?> get props => [];
}

@immutable
class RemindersListInitial extends RemindersListState {}

@immutable
class RemindersListLoading extends RemindersListState {}

@immutable
class RemindersListLoadingMore extends RemindersListState {}

@immutable
class RemindersListRefreshing extends RemindersListState {}

@immutable
class RemindersListLoaded extends RemindersListState {
  const RemindersListLoaded({
    required this.data,
  });

  final List<ReminderSummary> data;

  @override
  List<Object?> get props => [data];
}

@immutable
class RemindersListError extends RemindersListState {}
