part of 'testimonials_list_bloc.dart';

@immutable
abstract class TestimonialsListState extends Equatable {
  const TestimonialsListState();

  @override
  List<Object?> get props => [];
}

@immutable
class TestimonialsListInitial extends TestimonialsListState {}

@immutable
class TestimonialsListLoading extends TestimonialsListState {}

@immutable
class TestimonialsListLoadingMore extends TestimonialsListState {}

@immutable
class TestimonialsListRefreshing extends TestimonialsListState {}

@immutable
class TestimonialsListLoaded extends TestimonialsListState {
  const TestimonialsListLoaded({
    required this.data,
  });

  final List<TestimonialSummary> data;

  @override
  List<Object?> get props => [data];
}

@immutable
class TestimonialsListError extends TestimonialsListState {}
