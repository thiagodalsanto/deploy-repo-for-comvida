import 'package:bable2_data_api/src/glossary_api/dto/dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_glossary.freezed.dart';
part 'create_glossary.g.dart';

@Freezed(
  toJson: true,
)
class CreateGlossary with _$CreateGlossary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory CreateGlossary({
    required String term,
    required String definition,
    required List<GlossaryExternalResource> externalResources,
  }) = _CreateGlossary;
}
