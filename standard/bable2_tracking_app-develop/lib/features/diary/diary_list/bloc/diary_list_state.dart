part of 'diary_list_bloc.dart';

@immutable
abstract class DiaryListState extends Equatable {
  const DiaryListState();

  @override
  List<Object?> get props => [];
}

@immutable
class DiaryListInitial extends DiaryListState {}

@immutable
class DiaryListLoading extends DiaryListState {}

@immutable
class DiaryListLoadingMore extends DiaryListState {}

@immutable
class DiaryListRefreshing extends DiaryListState {}

@immutable
class DiaryListLoaded extends DiaryListState {
  const DiaryListLoaded({
    required this.data,
  });

  final List<DiaryEntrySummary> data;

  @override
  List<Object?> get props => [data];
}

@immutable
class DiaryListError extends DiaryListState {}
