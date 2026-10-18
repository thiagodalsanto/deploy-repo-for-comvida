import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_gallery_entries_options.freezed.dart';
part 'list_gallery_entries_options.g.dart';

@Freezed(
  toJson: true,
)
class ListGalleryEntriesOptions with _$ListGalleryEntriesOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListGalleryEntriesOptions({
    int? limit,
    int? page,
    int? offset,

    // Specific to this class
    String? label,
  }) = _ListGalleryEntriesOptions;
}
