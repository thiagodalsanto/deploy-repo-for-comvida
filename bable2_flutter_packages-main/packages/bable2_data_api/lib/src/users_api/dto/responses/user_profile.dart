import 'package:bable2_data_api/src/users_api/dto/common/user_profile_survivor.dart';
import 'package:bable2_data_api/src/users_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@Freezed(
  toJson: false,
)
class UserProfile with _$UserProfile {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory UserProfile({
    required String id,
    required UserType type,
    required String email,
    required bool acceptedMarketing,
    required String name,
    UserProfileSurvivor? survivor,
  }) = _UserProfile;

  factory UserProfile.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$UserProfileFromJson(json);
}
