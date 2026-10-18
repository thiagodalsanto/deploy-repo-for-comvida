part of 'testimonials_details_cubit.dart';

@immutable
abstract class TestimonialsDetailsState extends Equatable {
  const TestimonialsDetailsState({
    this.data,
  });

  final Testimonial? data;

  @override
  List<Object?> get props => [data];
}

@immutable
class TestimonialsDetailsInitial extends TestimonialsDetailsState {}

@immutable
class TestimonialsDetailsLoading extends TestimonialsDetailsState {}

@immutable
class TestimonialsDetailsLoaded extends TestimonialsDetailsState {
  const TestimonialsDetailsLoaded({required super.data});
}

@immutable
class TestimonialsDetailsError extends TestimonialsDetailsState {}
