import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_glossary_options.freezed.dart';
part 'list_glossary_options.g.dart';

@Freezed(
  toJson: true,
)
class ListGlossaryOptions with _$ListGlossaryOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListGlossaryOptions({
    int? limit,
    int? page,
    int? offset,

    // Specific to this class
    String? term,
  }) = _ListGlossaryOptions;
}
