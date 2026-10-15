import 'package:bable2_data_api/src/models/models.dart';
import 'package:bable2_data_api/src/testimonials_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'testimonial_summary.freezed.dart';
part 'testimonial_summary.g.dart';

@Freezed(
  toJson: false,
)
class TestimonialSummary with _$TestimonialSummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory TestimonialSummary({
    required String id,
    required TestimonialType type,
    required String name,
    required String summary,
    required FileDocument cover,
    required DateTime createdAt,
    int? age,
    DateTime? updatedAt,
  }) = _TestimonialSummary;

  factory TestimonialSummary.fromJson(Map<String, Object?> json) =>
      _$TestimonialSummaryFromJson(json);
}
