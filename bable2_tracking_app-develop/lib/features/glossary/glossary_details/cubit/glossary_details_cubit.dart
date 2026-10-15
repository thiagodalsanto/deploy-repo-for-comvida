import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'glossary_details_state.dart';

class GlossaryDetailsCubit extends Cubit<GlossaryDetailsState> {
  GlossaryDetailsCubit({
    required this.bable2Repository,
    required this.glossaryId,
  }) : super(GlossaryDetailsInitial());

  final Bable2Repository bable2Repository;
  final String glossaryId;

  Future<void> fetchData() async {
    emit(GlossaryDetailsLoading());

    try {
      final data = await bable2Repository.glossary!.getGlossary(glossaryId);

      emit(GlossaryDetailsLoaded(data: data));
    } catch (e) {
      log(e.toString());

      emit(GlossaryDetailsError());
    }
  }
}
