part of 'diary_actions_cubit.dart';

@immutable
abstract class DiaryActionsState extends Equatable {
  const DiaryActionsState();

  @override
  List<Object> get props => [];
}

@immutable
class DiaryActionsInitial extends DiaryActionsState {}

@immutable
class DiaryActionsLoading extends DiaryActionsState {}

@immutable
class DiaryActionsDeleteSuccess extends DiaryActionsState {}

@immutable
class DiaryActionsError extends DiaryActionsState {}
