import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'sign_up_caregiver_validation_state.dart';

class SignUpCaregiverValidationCubit
    extends Cubit<SignUpCaregiverValidationState> {
  SignUpCaregiverValidationCubit() : super(SignUpCaregiverValidationInitial());

  void reset() => emit(SignUpCaregiverValidationInitial());
  void requestValidation() => emit(SignUpCaregiverValidationRequested());
  void validationSuccess() => emit(SignUpCaregiverValidationSuccess());
  void validationFail() => emit(SignUpCaregiverValidationFailed());
}
