part of 'onboarding_cubit.dart';

@immutable
abstract class OnboardingState extends Equatable {
  const OnboardingState();

  @override
  List<Object?> get props => [];
}

@immutable
class OnboardingInitial extends OnboardingState {}

@immutable
class OnboardingPageChanged extends OnboardingState {
  const OnboardingPageChanged(
    this.pageIndex, {
    this.updatePageView = true,
  });

  final int pageIndex;
  final bool updatePageView;

  @override
  List<Object?> get props => [pageIndex, updatePageView];
}

@immutable
class OnboardingCompleted extends OnboardingState {}
