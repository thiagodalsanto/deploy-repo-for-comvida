import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_caregiver_sign_up.freezed.dart';
part 'auth_caregiver_sign_up.g.dart';

@Freezed(
  toJson: true,
)
class AuthCaregiverSignUp with _$AuthCaregiverSignUp {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory AuthCaregiverSignUp({
    required String email,
    required String password,
    required bool acceptedMarketing,
    required String name,
  }) = _AuthCaregiverSignUp;
}
