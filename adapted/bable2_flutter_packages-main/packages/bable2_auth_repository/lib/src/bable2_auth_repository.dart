import 'dart:async';
import 'dart:io';

import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_auth_repository/src/enums/enums.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class Bable2AuthRepository {
  Bable2AuthRepository({required Bable2AuthApi bable2AuthApi}) : _bable2AuthApi = bable2AuthApi;

  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';

  final Bable2AuthApi _bable2AuthApi;
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
  final StreamController<AuthStatus> _controller = StreamController<AuthStatus>();

  String? accessToken;
  String? _refreshToken;
  Future<AuthLoggedIn>? _refreshInFlight;

  Stream<AuthStatus> get status => _controller.stream;

  Future<void> init() async {
    accessToken = await _secureStorage.read(key: _accessTokenKey);
    _refreshToken = await _secureStorage.read(key: _refreshTokenKey);
  }

  Future<AuthLoggedIn> survivorSignUp(
    AuthSurvivorSignUp authSurvivorSignUp,
  ) async {
    try {
      final authLoggedIn = await _bable2AuthApi.survivorSignUp(authSurvivorSignUp);
      await _postLogin(authLoggedIn);

      return authLoggedIn;
    } on DioException catch (e) {
      await _postLogout();

      if (e.response?.statusCode == HttpStatus.conflict) {
        throw AuthEmailConflictException();
      }
      rethrow;
    }
  }

  Future<AuthLoggedIn> caregiverSignUp(
    AuthCaregiverSignUp authCaregiverSignUp,
  ) async {
    try {
      final authLoggedIn = await _bable2AuthApi.caregiverSignUp(authCaregiverSignUp);
      await _postLogin(authLoggedIn);

      return authLoggedIn;
    } on DioException catch (e) {
      await _postLogout();

      if (e.response?.statusCode == HttpStatus.conflict) {
        throw AuthEmailConflictException();
      }
      rethrow;
    }
  }

  Future<AuthLoggedIn> login(AuthLogin authLogin) async {
    try {
      final authLoggedIn = await _bable2AuthApi.login(authLogin);
      await _postLogin(authLoggedIn);

      return authLoggedIn;
    } on DioException catch (e) {
      await _postLogout();

      if (e.response?.statusCode == HttpStatus.unauthorized ||
          e.response?.statusCode == HttpStatus.forbidden) {
        throw AuthInvalidCredentialsException();
      }
      rethrow;
    }
  }

  Future<AuthLoggedIn> refreshTokens() async {
    final refreshInFlight = _refreshInFlight;
    if (refreshInFlight != null) return refreshInFlight;

    late final Future<AuthLoggedIn> refresh;
    refresh = _refreshTokens().whenComplete(() {
      if (identical(_refreshInFlight, refresh)) {
        _refreshInFlight = null;
      }
    });
    _refreshInFlight = refresh;

    return refresh;
  }

  Future<AuthLoggedIn> _refreshTokens() async {
    if (_refreshToken == null) throw Exception('Refresh token is null');

    try {
      final authLoggedIn = await _bable2AuthApi.refreshTokens(
        refreshToken: 'Bearer $_refreshToken',
      );
      await _postLogin(authLoggedIn);

      return authLoggedIn;
    } on DioException catch (e) {
      await _postLogout();

      if (e.response?.statusCode == HttpStatus.unauthorized ||
          e.response?.statusCode == HttpStatus.forbidden) {
        throw AuthInvalidCredentialsException();
      }
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await _bable2AuthApi.logout();
    } catch (e) {
      rethrow;
    } finally {
      await _postLogout();
    }
  }

  Future<void> _postLogin(AuthLoggedIn authLoggedIn) async {
    accessToken = authLoggedIn.accessToken;
    _refreshToken = authLoggedIn.refreshToken;

    // Store access token and refresh token into Secure Storage (encrypted)
    await _secureStorage.write(
      key: _accessTokenKey,
      value: authLoggedIn.accessToken,
    );
    await _secureStorage.write(
      key: _refreshTokenKey,
      value: authLoggedIn.refreshToken,
    );

    _controller.add(AuthStatus.authenticated);
  }

  Future<void> _postLogout() async {
    accessToken = null;
    _refreshToken = null;

    // Remove access token and refresh token from Secure Storage
    await _secureStorage.delete(key: _accessTokenKey);
    await _secureStorage.delete(key: _refreshTokenKey);

    _controller.add(AuthStatus.unauthenticated);
  }
}
