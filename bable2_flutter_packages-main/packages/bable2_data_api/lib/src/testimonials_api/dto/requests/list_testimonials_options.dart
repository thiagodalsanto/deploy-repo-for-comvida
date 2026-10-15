import 'package:bable2_data_api/src/models/models.dart';
import 'package:bable2_data_api/src/testimonials_api/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_testimonials_options.freezed.dart';
part 'list_testimonials_options.g.dart';

@Freezed(
  toJson: true,
)
class ListTestimonialsOptions with _$ListTestimonialsOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListTestimonialsOptions({
    // Specific to this class
    TestimonialType? type,

    // Pagination parameters
    int? limit,
    int? page,
    int? offset,
  }) = _ListTestimonialsOptions;
}
