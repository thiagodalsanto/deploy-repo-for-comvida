import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/testimonials/testimonials_list/enums/enums.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'testimonials_list_event.dart';
part 'testimonials_list_state.dart';

class TestimonialsListBloc
    extends Bloc<TestimonialsListEvent, TestimonialsListState> {
  TestimonialsListBloc({
    required this.bable2Repository,
    required this.category,
    this.fetchLimit = 20,
    this.expandLimit = 5,
  })  : _offset = 0,
        super(TestimonialsListInitial()) {
    on<TestimonialsListFetchEvent>(
      (event, emit) async {
        emit(TestimonialsListLoading());

        _offset = 0;

        await _fetchData(emit, fetchLimit);
      },
      transformer: droppable(),
    );

    on<TestimonialsListFetchMoreEvent>(
      (event, emit) async {
        emit(TestimonialsListLoadingMore());

        await _fetchData(emit, expandLimit);
      },
      transformer: blocDebounce(const Duration(milliseconds: 50)),
    );

    on<TestimonialsListRefreshEvent>(
      (event, emit) async {
        emit(TestimonialsListRefreshing());

        _offset = 0;

        await _fetchData(emit, fetchLimit);
      },
      transformer: droppable(),
    );
  }

  final Bable2Repository bable2Repository;
  final TestimonialCategory category;
  final int fetchLimit;
  final int expandLimit;

  int _offset;

  Future<void> _fetchData(
    Emitter<TestimonialsListState> emit,
    int limit,
  ) async {
    try {
      PaginateResult<TestimonialSummary> pagination;

      if (category == TestimonialCategory.favorites) {
        pagination =
            await bable2Repository.testimonials!.getTestimonialsFavorites(
          ListTestimonialsFavoritesOptions(
            limit: limit,
            offset: _offset,
          ),
        );
      } else {
        final type = category == TestimonialCategory.survivor
            ? TestimonialType.survivor
            : TestimonialType.caregiver;

        pagination = await bable2Repository.testimonials!.getTestimonials(
          ListTestimonialsOptions(
            type: type,
            limit: limit,
            offset: _offset,
          ),
        );
      }

      // Check if testimonial is valid (API may return all fields empty in case
      //a non existing testimonial is still present in the database as favorite)
      final testimonials = pagination.docs.toList()
        ..removeWhere((testimonial) => testimonial.id.isEmpty);

      emit(TestimonialsListLoaded(data: testimonials));

      _offset += pagination.docs.length;
    } catch (e) {
      log(e.toString());

      emit(TestimonialsListError());
    }
  }
}
