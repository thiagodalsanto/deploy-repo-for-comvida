import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'links_list_event.dart';
part 'links_list_state.dart';

class LinksListBloc extends Bloc<LinksListEvent, LinksListState> {
  LinksListBloc({
    required this.bable2Repository,
    this.fetchLimit = 20,
    this.expandLimit = 5,
  })  : _offset = 0,
        super(LinksListInitial()) {
    on<LinksListFetchEvent>(
      (event, emit) async {
        emit(LinksListLoading());

        _offset = 0;

        await _fetchData(emit, fetchLimit);
      },
      transformer: droppable(),
    );

    on<LinksListFetchMoreEvent>(
      (event, emit) async {
        emit(LinksListLoadingMore());

        await _fetchData(emit, expandLimit);
      },
      transformer: blocDebounce(const Duration(milliseconds: 50)),
    );

    on<LinksListRefreshEvent>(
      (event, emit) async {
        emit(LinksListRefreshing());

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

  Future<void> _fetchData(Emitter<LinksListState> emit, int limit) async {
    try {
      final pagination = await bable2Repository.links!.getLinks(
        ListLinksOptions(
          limit: limit,
          offset: _offset,
        ),
      );

      emit(LinksListLoaded(data: pagination.docs));

      _offset += pagination.docs.length;
    } catch (e) {
      log(e.toString());

      emit(LinksListError());
    }
  }
}
