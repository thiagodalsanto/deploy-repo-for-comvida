part of 'sign_up_survivor_validation_cubit.dart';

abstract class SignUpSurvivorValidationState extends Equatable {
  const SignUpSurvivorValidationState();

  @override
  List<Object> get props => [];
}

class SignUpSurvivorValidationInitial extends SignUpSurvivorValidationState {}

class SignUpSurvivorValidationRequested
    extends SignUpSurvivorValidationInitial {}

class SignUpSurvivorValidationSuccess extends SignUpSurvivorValidationInitial {}

class SignUpSurvivorValidationFailed extends SignUpSurvivorValidationInitial {}
