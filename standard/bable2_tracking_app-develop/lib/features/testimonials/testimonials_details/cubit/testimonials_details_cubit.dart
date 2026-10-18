import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'testimonials_details_state.dart';

class TestimonialsDetailsCubit extends Cubit<TestimonialsDetailsState> {
  TestimonialsDetailsCubit({
    required this.bable2Repository,
  }) : super(TestimonialsDetailsInitial());

  final Bable2Repository bable2Repository;

  Future<void> fetchData(String testimonialId) async {
    emit(TestimonialsDetailsLoading());

    try {
      final data =
          await bable2Repository.testimonials!.getTestimonial(testimonialId);

      emit(TestimonialsDetailsLoaded(data: data));
    } catch (e) {
      log(e.toString());

      emit(TestimonialsDetailsError());
    }
  }
}
