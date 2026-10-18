part of 'faq_list_bloc.dart';

@immutable
abstract class FaqListState extends Equatable {
  const FaqListState();

  @override
  List<Object?> get props => [];
}

@immutable
class FaqListInitial extends FaqListState {}

@immutable
class FaqListLoading extends FaqListState {}

@immutable
class FaqListLoadingMore extends FaqListState {}

@immutable
class FaqListRefreshing extends FaqListState {}

@immutable
class FaqListLoaded extends FaqListState {
  const FaqListLoaded({
    required this.data,
  });

  final List<FaqSummary> data;

  @override
  List<Object?> get props => [data];
}

@immutable
class FaqListError extends FaqListState {}
