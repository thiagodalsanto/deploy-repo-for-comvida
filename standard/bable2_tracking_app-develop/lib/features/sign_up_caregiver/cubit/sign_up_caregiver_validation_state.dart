part of 'sign_up_caregiver_validation_cubit.dart';

abstract class SignUpCaregiverValidationState extends Equatable {
  const SignUpCaregiverValidationState();

  @override
  List<Object> get props => [];
}

class SignUpCaregiverValidationInitial extends SignUpCaregiverValidationState {}

class SignUpCaregiverValidationRequested
    extends SignUpCaregiverValidationInitial {}

class SignUpCaregiverValidationSuccess
    extends SignUpCaregiverValidationInitial {}

class SignUpCaregiverValidationFailed
    extends SignUpCaregiverValidationInitial {}
