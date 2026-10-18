part of 'links_list_bloc.dart';

@immutable
abstract class LinksListEvent extends Equatable {
  const LinksListEvent();

  @override
  List<Object?> get props => [];
}

@immutable
class LinksListFetchEvent extends LinksListEvent {}

@immutable
class LinksListFetchMoreEvent extends LinksListEvent {}

@immutable
class LinksListRefreshEvent extends LinksListEvent {}
