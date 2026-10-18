import 'package:bable2_tracking_app/features/home/enums/home_tabs.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeProgress());

  void navigateIndex(int index) {
    return navigateTab(HomeTabs.values[index]);
  }

  void navigateTab(HomeTabs tab) {
    switch (tab) {
      case HomeTabs.progress:
        emit(HomeProgress());
        break;
      case HomeTabs.goals:
        emit(HomeGoals());
        break;
      case HomeTabs.diary:
        emit(HomeDiary());
        break;
      case HomeTabs.reminders:
        emit(HomeReminders());
        break;
    }
  }
}
