import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_link.freezed.dart';
part 'update_link.g.dart';

@Freezed(
  toJson: true,
)
class UpdateLink with _$UpdateLink {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory UpdateLink({
    required int order,
    required String title,
    required String description,
    required String url,
  }) = _UpdateLink;
}
