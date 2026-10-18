part of 'sign_up_caregiver_form_cubit.dart';

abstract class SignUpCaregiverFormState extends Equatable {
  const SignUpCaregiverFormState();

  @override
  List<Object> get props => [];
}

class SignUpCaregiverFormInitial extends SignUpCaregiverFormState {}

class SignUpCaregiverFormLoading extends SignUpCaregiverFormState {}

class SignUpCaregiverFormSuccess extends SignUpCaregiverFormState {}

class SignUpCaregiverFormEmailConflict extends SignUpCaregiverFormState {}

class SignUpCaregiverFormFailed extends SignUpCaregiverFormState {}
