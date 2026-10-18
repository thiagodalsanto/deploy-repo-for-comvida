import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:cross_file/cross_file.dart';

class GalleryEntriesRepository {
  const GalleryEntriesRepository({
    required GalleryEntriesApi galleryEntriesApi,
  }) : _galleryEntriesApi = galleryEntriesApi;

  final GalleryEntriesApi _galleryEntriesApi;

  Future<PaginateResult<GalleryEntrySummary>> getGalleryEntries(
    ListGalleryEntriesOptions options,
  ) =>
      _galleryEntriesApi.getGalleryEntries(options);

  Future<GalleryEntry> getGalleryEntry(String id) =>
      _galleryEntriesApi.getGalleryEntry(id);

  Future<GalleryEntry> createGalleryEntry(
    XFile file,
    CreateGalleryEntry galleryEntry,
  ) =>
      _galleryEntriesApi.createGalleryEntry(file, galleryEntry);

  Future<GalleryEntry> updateGalleryEntry(
    String id,
    XFile? file,
    UpdateGalleryEntry galleryEntry,
  ) =>
      _galleryEntriesApi.updateGalleryEntry(id, file, galleryEntry);

  Future<void> deleteGalleryEntry(String id) =>
      _galleryEntriesApi.deleteGalleryEntry(id);
}
