import 'package:freezed_annotation/freezed_annotation.dart';

part 'faq_summary.freezed.dart';
part 'faq_summary.g.dart';

@Freezed(
  toJson: false,
)
class FaqSummary with _$FaqSummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory FaqSummary({
    required String id,
    required int order,
    required String question,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _FaqSummary;

  factory FaqSummary.fromJson(Map<String, Object?> json) =>
      _$FaqSummaryFromJson(json);
}
