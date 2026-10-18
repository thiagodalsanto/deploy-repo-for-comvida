import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_login.freezed.dart';
part 'auth_login.g.dart';

@Freezed(
  toJson: true,
)
class AuthLogin with _$AuthLogin {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory AuthLogin({
    required String email,
    required String password,
  }) = _AuthLogin;
}
