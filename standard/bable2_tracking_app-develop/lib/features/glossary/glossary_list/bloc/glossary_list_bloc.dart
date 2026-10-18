import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'glossary_list_event.dart';
part 'glossary_list_state.dart';

const int fetchLimit = 20;

class GlossaryListBloc extends Bloc<GlossaryListEvent, GlossaryListState> {
  GlossaryListBloc({
    required this.bable2Repository,
  }) : super(GlossaryListInitial()) {
    on<GlossaryListFetchEvent>(
      (event, emit) async {
        emit(GlossaryListLoading());

        await _fetchData(emit);
      },
      transformer: droppable(),
    );

    on<GlossaryListFilterEvent>(
      (event, emit) async {
        emit(GlossaryListLoading());

        await _fetchData(emit, term: event.term);
      },
      transformer: blocDebounce(const Duration(milliseconds: 300)),
    );

    on<GlossaryListRefreshEvent>(
      (event, emit) async {
        emit(GlossaryListRefreshing());

        await _fetchData(emit);
      },
      transformer: droppable(),
    );
  }

  final Bable2Repository bable2Repository;

  Future<void> _fetchData(
    Emitter<GlossaryListState> emit, {
    String? term,
  }) async {
    try {
      final docs = <GlossarySummary>[];

      if (term != null && term.isEmpty) {
        term = null;
      }

      PaginateResult<GlossarySummary> pagination;
      var offset = 0;
      do {
        pagination = await bable2Repository.glossary!.getGlossaries(
          ListGlossaryOptions(
            limit: fetchLimit,
            offset: offset,
            term: term,
          ),
        );
        offset += pagination.docs.length;

        docs.addAll(pagination.docs);
      } while (pagination.totalDocs > offset);

      emit(GlossaryListLoaded(data: docs));
    } catch (e) {
      log(e.toString());

      emit(GlossaryListError());
    }
  }
}
