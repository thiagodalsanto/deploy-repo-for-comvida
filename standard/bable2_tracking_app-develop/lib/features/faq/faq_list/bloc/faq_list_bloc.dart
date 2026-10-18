import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'faq_list_event.dart';
part 'faq_list_state.dart';

class FaqListBloc extends Bloc<FaqListEvent, FaqListState> {
  FaqListBloc({
    required this.bable2Repository,
    this.fetchLimit = 20,
    this.expandLimit = 5,
  })  : _offset = 0,
        super(FaqListInitial()) {
    on<FaqListFetchEvent>(
      (event, emit) async {
        emit(FaqListLoading());

        _offset = 0;

        await _fetchData(emit, fetchLimit);
      },
      transformer: droppable(),
    );

    on<FaqListFetchMoreEvent>(
      (event, emit) async {
        emit(FaqListLoadingMore());

        await _fetchData(emit, expandLimit);
      },
      transformer: blocDebounce(const Duration(milliseconds: 50)),
    );

    on<FaqListRefreshEvent>(
      (event, emit) async {
        emit(FaqListRefreshing());

        _offset = 0;

        await _fetchData(emit, fetchLimit);
      },
      transformer: droppable(),
    );
  }

  final Bable2Repository bable2Repository;
  final int fetchLimit;
  final int expandLimit;

  int _offset;

  Future<void> _fetchData(Emitter<FaqListState> emit, int limit) async {
    try {
      final pagination = await bable2Repository.faq!.getFaqs(
        ListFaqOptions(
          limit: limit,
          offset: _offset,
        ),
      );

      emit(FaqListLoaded(data: pagination.docs));

      _offset += pagination.docs.length;
    } catch (e) {
      log(e.toString());

      emit(FaqListError());
    }
  }
}
