import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_rest_data_api/bable2_rest_data_api.dart';
import 'package:bable2_tracking_app/features/authentication/models/auth_user.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc({
    required Dio bable2Dio,
    required Bable2AuthRepository jwtAuthRepository,
    required Bable2Repository bable2Repository,
  })  : _bable2Dio = bable2Dio,
        _jwtAuthRepository = jwtAuthRepository,
        _bable2Repository = bable2Repository,
        super(AuthenticationUnknown()) {
    _setupDioInterceptors();

    on<_AuthenticationStatusChanged>(_onAuthenticationStatusChanged);

    on<AuthenticationRefreshTokensRequested>(
      _onAuthenticationRefreshTokensRequested,
    );

    on<AuthenticationLogoutRequested>(_onAuthenticationLogoutRequested);

    on<_AuthenticationExpired>(_onAuthenticationExpired);

    _authStatusSubscription = _jwtAuthRepository.status.listen(
      (status) => add(_AuthenticationStatusChanged(status)),
    );
  }

  final Dio _bable2Dio;
  final Bable2AuthRepository _jwtAuthRepository;
  final Bable2Repository _bable2Repository;

  late StreamSubscription<AuthStatus> _authStatusSubscription;

  @override
  Future<void> close() {
    _authStatusSubscription.cancel();
    return super.close();
  }

  void _setupDioInterceptors() {
    _bable2Dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException e, ErrorInterceptorHandler handler) async {
          if (e.response?.statusCode == HttpStatus.unauthorized) {
            final requestOptions = e.requestOptions;

            if (requestOptions.headers['Retry-Count'] == 1) {
              add(AuthenticationLogoutRequested());
              return;
            }

            // Refresh tokens
            try {
              await _jwtAuthRepository.refreshTokens();
            } catch (_) {
              return add(_AuthenticationExpired());
            }

            //setting retry count to 1 to prevent further concurrent calls
            requestOptions.headers['Retry-Count'] = 1;

            // Update the access token to retry the request
            final token = _jwtAuthRepository.accessToken;
            if (token != null) {
              requestOptions.headers['Authorization'] = 'Bearer $token';
            }

            final response = await _bable2Dio.fetch<dynamic>(requestOptions);
            return handler.resolve(response);
          }

          return handler.next(e); //continue
        },
      ),
    );
  }

  Future<void> _onAuthenticationStatusChanged(
    _AuthenticationStatusChanged event,
    Emitter<AuthenticationState> emit,
  ) async {
    switch (event.status) {
      case AuthStatus.unauthenticated:
        _resetAuthorizationHeader();
        return emit(const AuthenticationUnauthenticated());
      case AuthStatus.authenticated:
        _setAuthorizationHeader();

        final user = await _tryGetUser();
        return emit(
          user != null
              ? AuthenticationAuthenticated(user: user)
              : const AuthenticationUnauthenticated(),
        );
      case AuthStatus.unknown:
        _resetAuthorizationHeader();
        return emit(AuthenticationUnknown());
    }
  }

  Future<void> _onAuthenticationRefreshTokensRequested(
    AuthenticationRefreshTokensRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoading());

    try {
      await _jwtAuthRepository.refreshTokens();
    } on AuthInvalidCredentialsException {
      emit(const AuthenticationExpired());
    } catch (e) {
      log(e.toString());

      emit(const AuthenticationUnauthenticated());
    }
  }

  Future<void> _onAuthenticationLogoutRequested(
    AuthenticationLogoutRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoading());

    await _jwtAuthRepository.logout();
  }

  Future<void> _onAuthenticationExpired(
    _AuthenticationExpired event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(const AuthenticationExpired());
  }

  Future<AuthUser?> _tryGetUser() async {
    try {
      final userProfile = await _bable2Repository.users!.getUserProfile();

      return AuthUser(
        id: userProfile.id,
        type: userProfile.type,
        email: userProfile.email,
        name: userProfile.name,
      );
    } catch (e) {
      log(e.toString());

      return null;
    }
  }

  void _setAuthorizationHeader() {
    final token = _jwtAuthRepository.accessToken;
    if (token != null) {
      _bable2Dio.options.headers['Authorization'] = 'Bearer $token';
    }
  }

  void _resetAuthorizationHeader() {
    _bable2Dio.options.headers.remove('Authorization');
  }
}
