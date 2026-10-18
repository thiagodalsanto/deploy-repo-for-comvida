import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit({
    required this.pagesSize,
  })  : currentPageIndex = 0,
        super(OnboardingInitial());

  final int pagesSize;

  int currentPageIndex;

  void setPage(int index) {
    currentPageIndex = index;
    emit(
      OnboardingPageChanged(
        currentPageIndex,
        updatePageView: false,
      ),
    );
  }

  void nextPage() {
    if (currentPageIndex >= pagesSize - 1) {
      emit(OnboardingCompleted());
      return;
    }

    emit(OnboardingPageChanged(++currentPageIndex));
  }

  void previousPage() {
    if (currentPageIndex <= 0) return;

    emit(OnboardingPageChanged(--currentPageIndex));
  }
}
