part of 'glossary_list_bloc.dart';

@immutable
abstract class GlossaryListState extends Equatable {
  const GlossaryListState();

  @override
  List<Object?> get props => [];
}

@immutable
class GlossaryListInitial extends GlossaryListState {}

@immutable
class GlossaryListLoading extends GlossaryListState {}

@immutable
class GlossaryListRefreshing extends GlossaryListState {}

@immutable
class GlossaryListLoaded extends GlossaryListState {
  const GlossaryListLoaded({
    required this.data,
  });

  final List<GlossarySummary> data;

  @override
  List<Object?> get props => [data];
}

@immutable
class GlossaryListError extends GlossaryListState {}
