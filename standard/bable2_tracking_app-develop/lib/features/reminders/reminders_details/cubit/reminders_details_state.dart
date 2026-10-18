part of 'reminders_details_cubit.dart';

@immutable
abstract class RemindersDetailsState extends Equatable {
  const RemindersDetailsState({
    this.data,
  });

  final Reminder? data;

  @override
  List<Object?> get props => [data];
}

@immutable
class RemindersDetailsInitial extends RemindersDetailsState {}

@immutable
class RemindersDetailsLoading extends RemindersDetailsState {}

@immutable
class RemindersDetailsLoaded extends RemindersDetailsState {
  const RemindersDetailsLoaded({required super.data});
}

@immutable
class RemindersDetailsError extends RemindersDetailsState {}
