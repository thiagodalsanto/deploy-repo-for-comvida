part of 'testimonials_list_bloc.dart';

@immutable
abstract class TestimonialsListEvent extends Equatable {
  const TestimonialsListEvent();

  @override
  List<Object?> get props => [];
}

@immutable
class TestimonialsListFetchEvent extends TestimonialsListEvent {}

@immutable
class TestimonialsListFetchMoreEvent extends TestimonialsListEvent {}

@immutable
class TestimonialsListRefreshEvent extends TestimonialsListEvent {}
