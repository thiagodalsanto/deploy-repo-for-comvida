import 'package:freezed_annotation/freezed_annotation.dart';

part 'glossary_summary.freezed.dart';
part 'glossary_summary.g.dart';

@Freezed(
  toJson: false,
)
class GlossarySummary with _$GlossarySummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory GlossarySummary({
    required String id,
    required String term,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _GlossarySummary;

  factory GlossarySummary.fromJson(Map<String, Object?> json) =>
      _$GlossarySummaryFromJson(json);
}
