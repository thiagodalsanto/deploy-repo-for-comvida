import 'package:bable2_data_api/src/glossary_api/dto/dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'glossary.freezed.dart';
part 'glossary.g.dart';

@Freezed(
  toJson: false,
)
class Glossary with _$Glossary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory Glossary({
    required String id,
    required String term,
    required String definition,
    required DateTime createdAt,
    required List<GlossaryExternalResource> externalResources,
    DateTime? updatedAt,
  }) = _Glossary;

  factory Glossary.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GlossaryFromJson(json);
}
