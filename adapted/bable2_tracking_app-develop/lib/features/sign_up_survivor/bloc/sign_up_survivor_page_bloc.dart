import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'sign_up_survivor_page_event.dart';
part 'sign_up_survivor_page_state.dart';

class SignUpSurvivorPageBloc
    extends Bloc<SignUpSurvivorPageEvent, SignUpSurvivorPageState> {
  SignUpSurvivorPageBloc({
    required int pagesSize,
    int? currentPageIndex,
  })  : _pagesSize = pagesSize,
        _currentPageIndex = currentPageIndex ?? 0,
        super(
          SignUpSurvivorPageInitial(
            pageIndex: currentPageIndex ?? 0,
            pageSize: pagesSize,
          ),
        ) {
    on<SignUpSurvivorPagePreviousEvent>(
      _signUpSurvivorPagePreviousEvent,
      transformer: droppable(),
    );
    on<SignUpSurvivorPageNextEvent>(
      _signUpSurvivorPageNextEvent,
      transformer: droppable(),
    );
  }

  final int _pagesSize;

  int _currentPageIndex;

  void _signUpSurvivorPagePreviousEvent(
    SignUpSurvivorPagePreviousEvent event,
    Emitter<SignUpSurvivorPageState> emit,
  ) {
    if (_currentPageIndex <= 0) {
      emit(
        SignUpSurvivorPageNoPrevious(
          pageIndex: _currentPageIndex,
          pageSize: _pagesSize,
        ),
      );
      return;
    }
    emit(
      SignUpSurvivorPageChanged(
        pageIndex: --_currentPageIndex,
        pageSize: _pagesSize,
      ),
    );
  }

  void _signUpSurvivorPageNextEvent(
    SignUpSurvivorPageNextEvent event,
    Emitter<SignUpSurvivorPageState> emit,
  ) {
    if (_currentPageIndex >= _pagesSize - 1) {
      emit(
        SignUpSurvivorPageNoNext(
          pageIndex: _currentPageIndex,
          pageSize: _pagesSize,
        ),
      );
      return;
    }
    emit(
      SignUpSurvivorPageChanged(
        pageIndex: ++_currentPageIndex,
        pageSize: _pagesSize,
      ),
    );
    if (_currentPageIndex >= _pagesSize - 1) {
      emit(
        SignUpSurvivorPageLast(
          pageIndex: _currentPageIndex,
          pageSize: _pagesSize,
        ),
      );
    }
  }
}
