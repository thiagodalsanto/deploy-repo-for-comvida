import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:http_parser/http_parser.dart';
import 'package:retrofit/retrofit.dart';

part 'rest_gallery_entries_api.g.dart';

class RestGalleryEntriesApi extends GalleryEntriesApi {
  RestGalleryEntriesApi(
    Dio dio, {
    required String baseUrl,
  }) : _restGalleryEntriesApi = _RestGalleryEntriesApi(dio, baseUrl: baseUrl);

  final _RestGalleryEntriesApi _restGalleryEntriesApi;

  @override
  Future<PaginateResult<GalleryEntrySummary>> getGalleryEntries(
    ListGalleryEntriesOptions options,
  ) =>
      _restGalleryEntriesApi.getGalleryEntries(options);

  @override
  Future<GalleryEntry> getGalleryEntry(String id) =>
      _restGalleryEntriesApi.getGalleryEntry(id);

  @override
  Future<GalleryEntry> createGalleryEntry(
    XFile file,
    CreateGalleryEntry galleryEntry,
  ) async {
    MediaType? contentType;
    if (file.mimeType != null) {
      contentType = MediaType.parse(file.mimeType!);
    }

    final fileBytes = await file.readAsBytes();
    final multiPartFile = MultipartFile.fromBytes(
      fileBytes,
      filename: file.name,
      contentType: contentType,
    );

    final galleryEntryJson = galleryEntry.toJson();

    return _restGalleryEntriesApi.createGalleryEntry(
      file: [multiPartFile],
      label: galleryEntryJson['label'] as String?,
    );
  }

  @override
  Future<GalleryEntry> updateGalleryEntry(
    String id,
    XFile? file,
    UpdateGalleryEntry galleryEntry,
  ) async {
    final multiPartFiles = <MultipartFile>[];
    if (file != null) {
      MediaType? contentType;
      if (file.mimeType != null) {
        contentType = MediaType.parse(file.mimeType!);
      }

      final fileBytes = await file.readAsBytes();
      multiPartFiles.add(
        MultipartFile.fromBytes(
          fileBytes,
          filename: file.name,
          contentType: contentType,
        ),
      );
    }

    final galleryEntryJson = galleryEntry.toJson();

    return _restGalleryEntriesApi.updateGalleryEntry(
      id,
      file: multiPartFiles,
      label: galleryEntryJson['label'] as String?,
    );
  }

  @override
  Future<void> deleteGalleryEntry(String id) =>
      _restGalleryEntriesApi.deleteGalleryEntry(id);
}

@RestApi()
abstract class _RestGalleryEntriesApi {
  factory _RestGalleryEntriesApi(Dio dio, {required String baseUrl}) =
      __RestGalleryEntriesApi;

  @GET('/gallery-entries')
  Future<PaginateResult<GalleryEntrySummary>> getGalleryEntries(
    @Queries() ListGalleryEntriesOptions options,
  );

  @GET('/gallery-entries/{id}')
  Future<GalleryEntry> getGalleryEntry(@Path() String id);

  @POST('/gallery-entries')
  @MultiPart()
  Future<GalleryEntry> createGalleryEntry({
    @Part() required List<MultipartFile> file,
    @Part() String? label,
  });

  @PUT('/gallery-entries/{id}')
  @MultiPart()
  Future<GalleryEntry> updateGalleryEntry(
    @Path() String id, {
    @Part() required List<MultipartFile> file,
    @Part() String? label,
  });

  @DELETE('/gallery-entries/{id}')
  Future<void> deleteGalleryEntry(@Path() String id);
}
