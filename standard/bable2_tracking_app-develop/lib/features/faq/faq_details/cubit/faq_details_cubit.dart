import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'faq_details_state.dart';

class FaqDetailsCubit extends Cubit<FaqDetailsState> {
  FaqDetailsCubit({
    required this.bable2Repository,
  }) : super(FaqDetailsInitial());

  final Bable2Repository bable2Repository;

  Future<void> fetchData(String faqId) async {
    emit(FaqDetailsLoading());

    try {
      final data = await bable2Repository.faq!.getFaq(faqId);

      emit(FaqDetailsLoaded(data: data));
    } catch (e) {
      log(e.toString());

      emit(FaqDetailsError());
    }
  }
}
