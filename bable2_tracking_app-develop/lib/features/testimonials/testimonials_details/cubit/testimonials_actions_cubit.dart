import 'dart:developer';

import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'testimonials_actions_state.dart';

class TestimonialsActionsCubit extends Cubit<TestimonialsActionsState> {
  TestimonialsActionsCubit({
    required this.bable2Repository,
  }) : super(TestimonialsActionsInitial());

  final Bable2Repository bable2Repository;

  Future<void> favorite(String testimonialId) async {
    emit(TestimonialsActionsLoading());

    try {
      await bable2Repository.testimonials!
          .addTestimonialFavorite(testimonialId);

      emit(TestimonialsActionsFavoriteSuccess());
    } catch (e) {
      log(e.toString());

      return emit(TestimonialsActionsError());
    }
  }

  Future<void> unfavorite(String testimonialId) async {
    emit(TestimonialsActionsLoading());

    try {
      await bable2Repository.testimonials!
          .removeTestimonialFavorite(testimonialId);

      emit(TestimonialsActionsUnfavoriteSuccess());
    } catch (e) {
      log(e.toString());

      return emit(TestimonialsActionsError());
    }
  }
}
