part of 'testimonials_actions_cubit.dart';

@immutable
abstract class TestimonialsActionsState extends Equatable {
  const TestimonialsActionsState();

  @override
  List<Object> get props => [];
}

@immutable
class TestimonialsActionsInitial extends TestimonialsActionsState {}

@immutable
class TestimonialsActionsLoading extends TestimonialsActionsState {}

@immutable
class TestimonialsActionsFavoriteSuccess extends TestimonialsActionsState {}

@immutable
class TestimonialsActionsUnfavoriteSuccess extends TestimonialsActionsState {}

@immutable
class TestimonialsActionsError extends TestimonialsActionsState {}
