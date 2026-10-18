import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'gallery_entry.freezed.dart';
part 'gallery_entry.g.dart';

@Freezed(
  toJson: false,
)
class GalleryEntry with _$GalleryEntry {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory GalleryEntry({
    required String id,
    required FileDocument file,
    required DateTime createdAt,
    String? label,
    DateTime? updatedAt,
  }) = _GalleryEntry;

  factory GalleryEntry.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GalleryEntryFromJson(json);
}
