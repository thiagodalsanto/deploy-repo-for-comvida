import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_faq_options.freezed.dart';
part 'list_faq_options.g.dart';

@Freezed(
  toJson: true,
)
class ListFaqOptions with _$ListFaqOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListFaqOptions({
    int? limit,
    int? page,
    int? offset,
  }) = _ListFaqOptions;
}
