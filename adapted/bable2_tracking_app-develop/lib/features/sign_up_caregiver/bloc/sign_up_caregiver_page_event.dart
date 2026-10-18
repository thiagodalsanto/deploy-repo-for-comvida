part of 'sign_up_caregiver_page_bloc.dart';

@immutable
abstract class SignUpCaregiverPageEvent extends Equatable {
  const SignUpCaregiverPageEvent();

  @override
  List<Object?> get props => [];
}

@immutable
class SignUpCaregiverPagePreviousEvent extends SignUpCaregiverPageEvent {}

@immutable
class SignUpCaregiverPageNextEvent extends SignUpCaregiverPageEvent {}
