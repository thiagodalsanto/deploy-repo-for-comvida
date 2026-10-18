import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'gallery_entry_summary.freezed.dart';
part 'gallery_entry_summary.g.dart';

@Freezed(
  toJson: false,
)
class GalleryEntrySummary with _$GalleryEntrySummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory GalleryEntrySummary({
    required String id,
    required FileDocument file,
    required DateTime createdAt,
    String? label,
    DateTime? updatedAt,
  }) = _GalleryEntrySummary;

  factory GalleryEntrySummary.fromJson(Map<String, Object?> json) =>
      _$GalleryEntrySummaryFromJson(json);
}
