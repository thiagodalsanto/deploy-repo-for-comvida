import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_links_options.freezed.dart';
part 'list_links_options.g.dart';

@Freezed(
  toJson: true,
)
class ListLinksOptions with _$ListLinksOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListLinksOptions({
    int? limit,
    int? page,
    int? offset,
  }) = _ListLinksOptions;
}
