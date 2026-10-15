import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_gallery_entry.freezed.dart';
part 'create_gallery_entry.g.dart';

@Freezed(
  toJson: true,
)
class CreateGalleryEntry with _$CreateGalleryEntry {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory CreateGalleryEntry({
    String? label,
  }) = _CreateGalleryEntry;
}
