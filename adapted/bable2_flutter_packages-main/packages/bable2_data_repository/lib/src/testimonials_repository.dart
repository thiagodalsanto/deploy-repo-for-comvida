import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:cross_file/cross_file.dart';

class TestimonialsRepository {
  const TestimonialsRepository({
    required TestimonialsApi testimonialsApi,
  }) : _testimonialsApi = testimonialsApi;

  final TestimonialsApi _testimonialsApi;

  //#region General

  Future<PaginateResult<TestimonialSummary>> getTestimonials(
    ListTestimonialsOptions options,
  ) =>
      _testimonialsApi.getTestimonials(options);

  Future<Testimonial> getTestimonial(String id) =>
      _testimonialsApi.getTestimonial(id);

  Future<Testimonial> createTestimonial(
    XFile cover,
    XFile? video,
    XFile? audio,
    CreateTestimonial testimonial,
  ) =>
      _testimonialsApi.createTestimonial(cover, video, audio, testimonial);

  Future<Testimonial> updateTestimonial(
    String id,
    XFile? cover,
    XFile? video,
    XFile? audio,
    UpdateTestimonial testimonial,
  ) =>
      _testimonialsApi.updateTestimonial(id, cover, video, audio, testimonial);

  Future<void> deleteTestimonial(String id) =>
      _testimonialsApi.deleteTestimonial(id);

  //#endregion

  //#region Favorites

  Future<PaginateResult<TestimonialSummary>> getTestimonialsFavorites(
    ListTestimonialsFavoritesOptions options,
  ) =>
      _testimonialsApi.getTestimonialsFavorites(options);

  Future<TestimonialSummary> addTestimonialFavorite(
    String id,
  ) =>
      _testimonialsApi.addTestimonialFavorite(id);

  Future<void> removeTestimonialFavorite(String id) =>
      _testimonialsApi.removeTestimonialFavorite(id);

  //#endregion
}
