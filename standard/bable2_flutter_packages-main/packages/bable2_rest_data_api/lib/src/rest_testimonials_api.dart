import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:http_parser/http_parser.dart';
import 'package:retrofit/retrofit.dart';

part 'rest_testimonials_api.g.dart';

class RestTestimonialsApi extends TestimonialsApi {
  RestTestimonialsApi(
    Dio dio, {
    required String baseUrl,
  }) : _restTestimonialsApi = _RestTestimonialsApi(dio, baseUrl: baseUrl);

  final _RestTestimonialsApi _restTestimonialsApi;

  //#region General

  @override
  Future<PaginateResult<TestimonialSummary>> getTestimonials(
    ListTestimonialsOptions options,
  ) =>
      _restTestimonialsApi.getTestimonials(options);

  @override
  Future<Testimonial> getTestimonial(String id) =>
      _restTestimonialsApi.getTestimonial(id);

  @override
  Future<Testimonial> createTestimonial(
    XFile cover,
    XFile? video,
    XFile? audio,
    CreateTestimonial testimonial,
  ) async {
    // Cover
    MediaType? coverContentType;
    if (cover.mimeType != null) {
      coverContentType = MediaType.parse(cover.mimeType!);
    }

    final coverFileBytes = await cover.readAsBytes();
    final coverMultiPartFile = MultipartFile.fromBytes(
      coverFileBytes,
      filename: cover.name,
      contentType: coverContentType,
    );

    // Video
    final videoMultiPartFiles = <MultipartFile>[];
    if (video != null) {
      MediaType? videoContentType;
      if (video.mimeType != null) {
        videoContentType = MediaType.parse(video.mimeType!);
      }

      final videoFileBytes = await video.readAsBytes();
      videoMultiPartFiles.add(
        MultipartFile.fromBytes(
          videoFileBytes,
          filename: video.name,
          contentType: videoContentType,
        ),
      );
    }

    // Audio
    final audioMultiPartFiles = <MultipartFile>[];
    if (audio != null) {
      MediaType? audioContentType;
      if (cover.mimeType != null) {
        audioContentType = MediaType.parse(audio.mimeType!);
      }

      final audioFileBytes = await audio.readAsBytes();
      audioMultiPartFiles.add(
        MultipartFile.fromBytes(
          audioFileBytes,
          filename: audio.name,
          contentType: audioContentType,
        ),
      );
    }

    // Request
    final testimonialJson = testimonial.toJson();

    return _restTestimonialsApi.createTestimonial(
      cover: [coverMultiPartFile],
      video: videoMultiPartFiles,
      audio: audioMultiPartFiles,
      type: testimonialJson['type'] as int,
      name: testimonialJson['name'] as String,
      summary: testimonialJson['summary'] as String,
      testimonial: testimonialJson['testimonial'] as String,
      age: testimonialJson['age'] as int?,
    );
  }

  @override
  Future<Testimonial> updateTestimonial(
    String id,
    XFile? cover,
    XFile? video,
    XFile? audio,
    UpdateTestimonial testimonial,
  ) async {
    // Cover
    final coverMultiPartFiles = <MultipartFile>[];
    if (cover != null) {
      MediaType? coverContentType;
      if (cover.mimeType != null) {
        coverContentType = MediaType.parse(cover.mimeType!);
      }

      final coverFileBytes = await cover.readAsBytes();
      coverMultiPartFiles.add(
        MultipartFile.fromBytes(
          coverFileBytes,
          filename: cover.name,
          contentType: coverContentType,
        ),
      );
    }

    // Video
    final audioMultiPartFiles = <MultipartFile>[];
    if (audio != null) {
      MediaType? audioContentType;
      if (audio.mimeType != null) {
        audioContentType = MediaType.parse(audio.mimeType!);
      }

      final audioFileBytes = await audio.readAsBytes();
      audioMultiPartFiles.add(
        MultipartFile.fromBytes(
          audioFileBytes,
          filename: audio.name,
          contentType: audioContentType,
        ),
      );
    }

    // Audio
    final videoMultiPartFiles = <MultipartFile>[];
    if (video != null) {
      MediaType? videoContentType;
      if (video.mimeType != null) {
        videoContentType = MediaType.parse(video.mimeType!);
      }

      final videoFileBytes = await video.readAsBytes();
      videoMultiPartFiles.add(
        MultipartFile.fromBytes(
          videoFileBytes,
          filename: video.name,
          contentType: videoContentType,
        ),
      );
    }

    // Request
    final testimonialJson = testimonial.toJson();

    return _restTestimonialsApi.updateTestimonial(
      id,
      cover: coverMultiPartFiles,
      video: videoMultiPartFiles,
      audio: audioMultiPartFiles,
      type: testimonialJson['type'] as int,
      name: testimonialJson['name'] as String,
      summary: testimonialJson['summary'] as String,
      testimonial: testimonialJson['testimonial'] as String,
      age: testimonialJson['age'] as int?,
      removeVideo: testimonialJson['remove_video'] as bool?,
      removeAudio: testimonialJson['remove_audio'] as bool?,
    );
  }

  @override
  Future<void> deleteTestimonial(String id) =>
      _restTestimonialsApi.deleteTestimonial(id);

  //#endregion

  //#region Favorites

  @override
  Future<PaginateResult<TestimonialSummary>> getTestimonialsFavorites(
    ListTestimonialsFavoritesOptions options,
  ) =>
      _restTestimonialsApi.getTestimonialsFavorites(options);

  @override
  Future<TestimonialSummary> addTestimonialFavorite(String id) =>
      _restTestimonialsApi.addTestimonialFavorite(id);

  @override
  Future<void> removeTestimonialFavorite(String id) =>
      _restTestimonialsApi.removeTestimonialFavorite(id);

  //#endregion
}

@RestApi()
abstract class _RestTestimonialsApi {
  factory _RestTestimonialsApi(Dio dio, {required String baseUrl}) =
      __RestTestimonialsApi;

  //#region General

  @GET('/testimonials')
  Future<PaginateResult<TestimonialSummary>> getTestimonials(
    @Queries() ListTestimonialsOptions options,
  );

  @GET('/testimonials/{id}')
  Future<Testimonial> getTestimonial(@Path() String id);

  @POST('/testimonials')
  @MultiPart()
  Future<Testimonial> createTestimonial({
    @Part() required List<MultipartFile> cover,
    @Part() required List<MultipartFile> video,
    @Part() required List<MultipartFile> audio,
    @Part() required int type,
    @Part() required String name,
    @Part() required String summary,
    @Part() required String testimonial,
    @Part() int? age,
  });

  @PUT('/testimonials/{id}')
  @MultiPart()
  Future<Testimonial> updateTestimonial(
    @Path() String id, {
    @Part() required List<MultipartFile> cover,
    @Part() required List<MultipartFile> video,
    @Part() required List<MultipartFile> audio,
    @Part() required int type,
    @Part() required String name,
    @Part() required String summary,
    @Part() required String testimonial,
    @Part() int? age,
    @Part() bool? removeVideo,
    @Part() bool? removeAudio,
  });

  @DELETE('/testimonials/{id}')
  Future<void> deleteTestimonial(@Path() String id);

  //#endregion

  //#region Favorites

  @GET('/testimonials/favorites')
  Future<PaginateResult<TestimonialSummary>> getTestimonialsFavorites(
    @Queries() ListTestimonialsFavoritesOptions options,
  );

  @POST('/testimonials/favorites/{id}')
  Future<TestimonialSummary> addTestimonialFavorite(
    @Path() String id,
  );

  @DELETE('/testimonials/favorites/{id}')
  Future<void> removeTestimonialFavorite(@Path() String id);

  //#endregion
}
