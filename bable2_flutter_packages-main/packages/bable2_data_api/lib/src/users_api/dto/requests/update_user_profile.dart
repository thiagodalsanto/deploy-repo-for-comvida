import 'package:bable2_data_api/src/users_api/dto/common/user_profile_survivor.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_user_profile.freezed.dart';
part 'update_user_profile.g.dart';

@Freezed(
  toJson: true,
)
class UpdateUserProfile with _$UpdateUserProfile {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory UpdateUserProfile({
    required String email,
    required bool acceptedMarketing,
    required String name,
    UserProfileSurvivor? survivor,
  }) = _UpdateUserProfile;
}
