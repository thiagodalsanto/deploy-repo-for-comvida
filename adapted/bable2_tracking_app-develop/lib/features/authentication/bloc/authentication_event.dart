part of 'authentication_bloc.dart';

@immutable
abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

@immutable
class _AuthenticationStatusChanged extends AuthenticationEvent {
  const _AuthenticationStatusChanged(this.status);

  final AuthStatus status;
}

@immutable
class AuthenticationRefreshTokensRequested extends AuthenticationEvent {}

@immutable
class AuthenticationLogoutRequested extends AuthenticationEvent {}

@immutable
class _AuthenticationExpired extends AuthenticationEvent {}
