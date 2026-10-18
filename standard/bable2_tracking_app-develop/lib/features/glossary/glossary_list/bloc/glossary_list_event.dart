part of 'glossary_list_bloc.dart';

@immutable
abstract class GlossaryListEvent extends Equatable {
  const GlossaryListEvent();

  @override
  List<Object?> get props => [];
}

@immutable
class GlossaryListFetchEvent extends GlossaryListEvent {}

@immutable
class GlossaryListFilterEvent extends GlossaryListEvent {
  const GlossaryListFilterEvent({
    required this.term,
  });

  final String? term;

  @override
  List<Object?> get props => [term];
}

@immutable
class GlossaryListRefreshEvent extends GlossaryListEvent {}
