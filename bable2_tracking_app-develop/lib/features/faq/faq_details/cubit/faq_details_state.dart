part of 'faq_details_cubit.dart';

@immutable
abstract class FaqDetailsState extends Equatable {
  const FaqDetailsState({
    this.data,
  });

  final Faq? data;

  @override
  List<Object?> get props => [data];
}

@immutable
class FaqDetailsInitial extends FaqDetailsState {}

@immutable
class FaqDetailsLoading extends FaqDetailsState {}

@immutable
class FaqDetailsLoaded extends FaqDetailsState {
  const FaqDetailsLoaded({required super.data});
}

@immutable
class FaqDetailsError extends FaqDetailsState {}
