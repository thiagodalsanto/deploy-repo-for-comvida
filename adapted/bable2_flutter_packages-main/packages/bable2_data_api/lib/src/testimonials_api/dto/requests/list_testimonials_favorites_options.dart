import 'package:bable2_data_api/src/models/models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_testimonials_favorites_options.freezed.dart';
part 'list_testimonials_favorites_options.g.dart';

@Freezed(
  toJson: true,
)
class ListTestimonialsFavoritesOptions with _$ListTestimonialsFavoritesOptions {
  @Implements<PaginateOptions>()
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory ListTestimonialsFavoritesOptions({
    int? limit,
    int? page,
    int? offset,
  }) = _ListTestimonialsFavoritesOptions;
}
