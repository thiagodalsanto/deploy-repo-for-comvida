import 'package:bable2_data_api/src/models/models.dart';
import 'package:bable2_data_api/src/testimonials_api/dto/dto.dart';
import 'package:cross_file/cross_file.dart';

export 'dto/dto.dart';
export 'enums/enums.dart';

abstract class TestimonialsApi {
  const TestimonialsApi();

  //#region General

  Future<PaginateResult<TestimonialSummary>> getTestimonials(
    ListTestimonialsOptions options,
  );

  Future<Testimonial> getTestimonial(String id);

  Future<Testimonial> createTestimonial(
    XFile cover,
    XFile? video,
    XFile? audio,
    CreateTestimonial testimonial,
  );

  Future<Testimonial> updateTestimonial(
    String id,
    XFile? cover,
    XFile? video,
    XFile? audio,
    UpdateTestimonial testimonial,
  );

  Future<void> deleteTestimonial(String id);

  //#endregion

  //#region Favorites

  Future<PaginateResult<TestimonialSummary>> getTestimonialsFavorites(
    ListTestimonialsFavoritesOptions options,
  );

  Future<TestimonialSummary> addTestimonialFavorite(String id);

  Future<void> removeTestimonialFavorite(String id);

  //#endregion
}
