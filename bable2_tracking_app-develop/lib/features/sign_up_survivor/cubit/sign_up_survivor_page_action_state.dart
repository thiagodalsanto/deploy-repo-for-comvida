part of 'sign_up_survivor_page_action_cubit.dart';

abstract class SignUpSurvivorPageActionState extends Equatable {
  const SignUpSurvivorPageActionState();

  @override
  List<Object> get props => [];
}

class SignUpSurvivorPageActionNext extends SignUpSurvivorPageActionState {}

class SignUpSurvivorPageActionSkip extends SignUpSurvivorPageActionState {}

class SignUpSurvivorPageActionSubmit extends SignUpSurvivorPageActionState {}
