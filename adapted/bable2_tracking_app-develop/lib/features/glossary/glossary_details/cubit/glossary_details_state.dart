part of 'glossary_details_cubit.dart';

@immutable
abstract class GlossaryDetailsState extends Equatable {
  const GlossaryDetailsState({
    this.data,
  });

  final Glossary? data;

  @override
  List<Object?> get props => [data];
}

@immutable
class GlossaryDetailsInitial extends GlossaryDetailsState {}

@immutable
class GlossaryDetailsLoading extends GlossaryDetailsState {}

@immutable
class GlossaryDetailsLoaded extends GlossaryDetailsState {
  const GlossaryDetailsLoaded({required super.data});
}

@immutable
class GlossaryDetailsError extends GlossaryDetailsState {}
