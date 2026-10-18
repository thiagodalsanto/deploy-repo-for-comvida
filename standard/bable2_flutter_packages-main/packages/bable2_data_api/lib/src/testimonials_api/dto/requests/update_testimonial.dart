import 'package:bable2_data_api/src/testimonials_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_testimonial.freezed.dart';
part 'update_testimonial.g.dart';

@Freezed(
  toJson: true,
)
class UpdateTestimonial with _$UpdateTestimonial {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory UpdateTestimonial({
    required TestimonialType type,
    required String name,
    required String summary,
    required String testimonial,
    int? age,
    bool? removeVideo,
    bool? removeAudio,
  }) = _UpdateTestimonial;
}
