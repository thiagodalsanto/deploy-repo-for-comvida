part of 'diary_list_bloc.dart';

@immutable
abstract class DiaryListEvent extends Equatable {
  const DiaryListEvent();

  @override
  List<Object?> get props => [];
}

@immutable
class DiaryListFetchEvent extends DiaryListEvent {}

@immutable
class DiaryListFetchMoreEvent extends DiaryListEvent {}

@immutable
class DiaryListRefreshEvent extends DiaryListEvent {}
