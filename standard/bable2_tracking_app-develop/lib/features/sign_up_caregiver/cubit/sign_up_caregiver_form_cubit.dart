import 'dart:developer';

import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'sign_up_caregiver_form_state.dart';

class SignUpCaregiverFormCubit extends Cubit<SignUpCaregiverFormState> {
  SignUpCaregiverFormCubit({
    required this.authRepository,
  })  : fields = SignUpCaregiverFields(),
        super(SignUpCaregiverFormInitial());

  final Bable2AuthRepository authRepository;
  final SignUpCaregiverFields fields;

  Future<void> submitForm() async {
    emit(SignUpCaregiverFormLoading());

    try {
      await authRepository.caregiverSignUp(
        AuthCaregiverSignUp(
          email: fields.email!,
          password: fields.password!,
          acceptedMarketing: fields.marketing ?? false,
          name: fields.name!,
        ),
      );

      emit(SignUpCaregiverFormSuccess());
    } on AuthEmailConflictException {
      emit(SignUpCaregiverFormEmailConflict());
    } catch (e) {
      log(e.toString());

      emit(SignUpCaregiverFormFailed());
    }
  }
}
