part of 'faq_list_bloc.dart';

@immutable
abstract class FaqListEvent extends Equatable {
  const FaqListEvent();

  @override
  List<Object?> get props => [];
}

@immutable
class FaqListFetchEvent extends FaqListEvent {}

@immutable
class FaqListFetchMoreEvent extends FaqListEvent {}

@immutable
class FaqListRefreshEvent extends FaqListEvent {}
