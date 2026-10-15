part of 'sign_up_survivor_form_cubit.dart';

abstract class SignUpSurvivorFormState extends Equatable {
  const SignUpSurvivorFormState();

  @override
  List<Object> get props => [];
}

class SignUpSurvivorFormInitial extends SignUpSurvivorFormState {}

class SignUpSurvivorFormLoading extends SignUpSurvivorFormState {}

class SignUpSurvivorFormSuccess extends SignUpSurvivorFormState {}

class SignUpSurvivorFormEmailConflict extends SignUpSurvivorFormState {}

class SignUpSurvivorFormFailed extends SignUpSurvivorFormState {}
