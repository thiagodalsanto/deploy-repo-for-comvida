part of 'reminders_list_bloc.dart';

@immutable
abstract class RemindersListEvent extends Equatable {
  const RemindersListEvent();

  @override
  List<Object?> get props => [];
}

@immutable
class RemindersListFetchEvent extends RemindersListEvent {}

@immutable
class RemindersListFetchMoreEvent extends RemindersListEvent {}

@immutable
class RemindersListRefreshEvent extends RemindersListEvent {}
