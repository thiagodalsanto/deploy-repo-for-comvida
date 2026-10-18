import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'sign_up_survivor_validation_state.dart';

class SignUpSurvivorValidationCubit
    extends Cubit<SignUpSurvivorValidationState> {
  SignUpSurvivorValidationCubit() : super(SignUpSurvivorValidationInitial());

  void reset() => emit(SignUpSurvivorValidationInitial());
  void requestValidation() => emit(SignUpSurvivorValidationRequested());
  void validationSuccess() => emit(SignUpSurvivorValidationSuccess());
  void validationFail() => emit(SignUpSurvivorValidationFailed());
}
