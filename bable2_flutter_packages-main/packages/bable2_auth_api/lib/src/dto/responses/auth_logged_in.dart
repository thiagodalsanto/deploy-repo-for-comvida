import 'package:bable2_auth_api/src/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_logged_in.freezed.dart';
part 'auth_logged_in.g.dart';

@Freezed(
  toJson: false,
)
class AuthLoggedIn with _$AuthLoggedIn {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory AuthLoggedIn({
    required String userId,
    required UserType type,
    required String accessToken,
    required String refreshToken,
    String? email,
  }) = _AuthLoggedIn;

  factory AuthLoggedIn.fromJson(Map<String, Object?> json) =>
      _$AuthLoggedInFromJson(json);
}
