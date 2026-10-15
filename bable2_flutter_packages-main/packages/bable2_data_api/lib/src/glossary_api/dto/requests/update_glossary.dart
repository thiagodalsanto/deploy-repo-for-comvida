import 'package:bable2_data_api/src/glossary_api/dto/dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_glossary.freezed.dart';
part 'update_glossary.g.dart';

@Freezed(
  toJson: true,
)
class UpdateGlossary with _$UpdateGlossary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory UpdateGlossary({
    required String term,
    required String definition,
    required List<GlossaryExternalResource> externalResources,
  }) = _UpdateGlossary;
}
