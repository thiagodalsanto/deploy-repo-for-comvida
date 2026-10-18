part of 'authentication_bloc.dart';

@immutable
abstract class AuthenticationState extends Equatable {
  const AuthenticationState({
    this.status = AuthStatus.unknown,
  });

  final AuthStatus status;

  @override
  List<Object?> get props => [status];
}

@immutable
class AuthenticationUnknown extends AuthenticationState {}

@immutable
class AuthenticationLoading extends AuthenticationState {}

@immutable
class AuthenticationExpired extends AuthenticationState {
  const AuthenticationExpired() : super(status: AuthStatus.unauthenticated);
}

@immutable
class AuthenticationAuthenticated extends AuthenticationState {
  const AuthenticationAuthenticated({
    required this.user,
  }) : super(status: AuthStatus.authenticated);

  final AuthUser user;

  @override
  List<Object?> get props => [status, user];
}

@immutable
class AuthenticationUnauthenticated extends AuthenticationState {
  const AuthenticationUnauthenticated()
      : super(status: AuthStatus.unauthenticated);
}
