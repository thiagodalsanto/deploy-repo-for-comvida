import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'sign_up_caregiver_page_event.dart';
part 'sign_up_caregiver_page_state.dart';

class SignUpCaregiverPageBloc
    extends Bloc<SignUpCaregiverPageEvent, SignUpCaregiverPageState> {
  SignUpCaregiverPageBloc({
    required int pagesSize,
    int? currentPageIndex,
  })  : _pagesSize = pagesSize,
        _currentPageIndex = currentPageIndex ?? 0,
        super(
          SignUpCaregiverPageInitial(
            pageIndex: currentPageIndex ?? 0,
            pageSize: pagesSize,
          ),
        ) {
    on<SignUpCaregiverPagePreviousEvent>(
      _signUpCaregiverPagePreviousEvent,
      transformer: droppable(),
    );
    on<SignUpCaregiverPageNextEvent>(
      _signUpCaregiverPageNextEvent,
      transformer: droppable(),
    );
  }

  final int _pagesSize;

  int _currentPageIndex;

  void _signUpCaregiverPagePreviousEvent(
    SignUpCaregiverPagePreviousEvent event,
    Emitter<SignUpCaregiverPageState> emit,
  ) {
    if (_currentPageIndex <= 0) {
      emit(
        SignUpCaregiverPageNoPrevious(
          pageIndex: _currentPageIndex,
          pageSize: _pagesSize,
        ),
      );
      return;
    }
    emit(
      SignUpCaregiverPageChanged(
        pageIndex: --_currentPageIndex,
        pageSize: _pagesSize,
      ),
    );
  }

  void _signUpCaregiverPageNextEvent(
    SignUpCaregiverPageNextEvent event,
    Emitter<SignUpCaregiverPageState> emit,
  ) {
    if (_currentPageIndex >= _pagesSize - 1) {
      emit(
        SignUpCaregiverPageNoNext(
          pageIndex: _currentPageIndex,
          pageSize: _pagesSize,
        ),
      );
      return;
    }
    emit(
      SignUpCaregiverPageChanged(
        pageIndex: ++_currentPageIndex,
        pageSize: _pagesSize,
      ),
    );
    if (_currentPageIndex >= _pagesSize - 1) {
      emit(
        SignUpCaregiverPageLast(
          pageIndex: _currentPageIndex,
          pageSize: _pagesSize,
        ),
      );
    }
  }
}
