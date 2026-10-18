part of 'login_cubit.dart';

@immutable
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

@immutable
class LoginInitial extends LoginState {}

@immutable
class LoginLoading extends LoginState {}

@immutable
class LoginSuccess extends LoginState {
  const LoginSuccess({required this.user});

  final AuthLoggedIn user;

  @override
  List<Object> get props => [user];
}

@immutable
class LoginInvalidCredentials extends LoginState {}

@immutable
class LoginFailed extends LoginState {}
