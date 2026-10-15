part of 'sign_up_caregiver_page_action_cubit.dart';

abstract class SignUpCaregiverPageActionState extends Equatable {
  const SignUpCaregiverPageActionState();

  @override
  List<Object> get props => [];
}

class SignUpCaregiverPageActionNext extends SignUpCaregiverPageActionState {}

class SignUpCaregiverPageActionSkip extends SignUpCaregiverPageActionState {}

class SignUpCaregiverPageActionSubmit extends SignUpCaregiverPageActionState {}
