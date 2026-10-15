import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_gallery_entry.freezed.dart';
part 'update_gallery_entry.g.dart';

@Freezed(
  toJson: true,
)
class UpdateGalleryEntry with _$UpdateGalleryEntry {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory UpdateGalleryEntry({
    String? label,
  }) = _UpdateGalleryEntry;
}
