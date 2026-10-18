import 'package:bable2_data_api/src/models/models.dart';
import 'package:bable2_data_api/src/testimonials_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'testimonial.freezed.dart';
part 'testimonial.g.dart';

@Freezed(
  toJson: false,
)
class Testimonial with _$Testimonial {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory Testimonial({
    required String id,
    required TestimonialType type,
    required String name,
    required String summary,
    required String testimonial,
    required FileDocument cover,
    required DateTime createdAt,
    int? age,
    FileDocument? video,
    FileDocument? audio,
    bool? isFavorite,
    DateTime? updatedAt,
  }) = _Testimonial;

  factory Testimonial.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$TestimonialFromJson(json);
}
