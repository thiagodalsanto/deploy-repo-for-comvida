part of 'sign_up_survivor_page_bloc.dart';

@immutable
abstract class SignUpSurvivorPageEvent extends Equatable {
  const SignUpSurvivorPageEvent();

  @override
  List<Object?> get props => [];
}

@immutable
class SignUpSurvivorPagePreviousEvent extends SignUpSurvivorPageEvent {}

@immutable
class SignUpSurvivorPageNextEvent extends SignUpSurvivorPageEvent {}
