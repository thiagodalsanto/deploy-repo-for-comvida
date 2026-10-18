part of 'links_list_bloc.dart';

@immutable
abstract class LinksListState extends Equatable {
  const LinksListState();

  @override
  List<Object?> get props => [];
}

@immutable
class LinksListInitial extends LinksListState {}

@immutable
class LinksListLoading extends LinksListState {}

@immutable
class LinksListLoadingMore extends LinksListState {}

@immutable
class LinksListRefreshing extends LinksListState {}

@immutable
class LinksListLoaded extends LinksListState {
  const LinksListLoaded({
    required this.data,
  });

  final List<LinkSummary> data;

  @override
  List<Object?> get props => [data];
}

@immutable
class LinksListError extends LinksListState {}
