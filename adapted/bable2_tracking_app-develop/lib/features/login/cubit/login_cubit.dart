import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_tracking_app/features/login/models/login_fields.model.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({
    required this.authRepository,
  })  : fields = LoginFields(),
        super(LoginInitial());

  final Bable2AuthRepository authRepository;
  final LoginFields fields;

  Future<void> submitForm() async {
    emit(LoginLoading());

    try {
      final authLoggedIn = await authRepository.login(
        AuthLogin(
          email: fields.email!,
          password: fields.password!,
        ),
      );

      emit(LoginSuccess(user: authLoggedIn));
    } on AuthInvalidCredentialsException {
      emit(LoginInvalidCredentials());
    } catch (e) {
      emit(LoginFailed());
    }
  }
}
