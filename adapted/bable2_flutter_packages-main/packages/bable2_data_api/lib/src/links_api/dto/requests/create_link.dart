import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_link.freezed.dart';
part 'create_link.g.dart';

@Freezed(
  toJson: true,
)
class CreateLink with _$CreateLink {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory CreateLink({
    required int order,
    required String title,
    required String description,
    required String url,
  }) = _CreateLink;
}
