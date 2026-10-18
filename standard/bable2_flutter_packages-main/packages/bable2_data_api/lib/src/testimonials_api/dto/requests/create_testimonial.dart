import 'package:bable2_data_api/src/testimonials_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_testimonial.freezed.dart';
part 'create_testimonial.g.dart';

@Freezed(
  toJson: true,
)
class CreateTestimonial with _$CreateTestimonial {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory CreateTestimonial({
    required TestimonialType type,
    required String name,
    required String summary,
    required String testimonial,
    int? age,
  }) = _CreateTestimonial;
}
