import 'package:bable2_data_api/src/gallery_entries_api/dto/dto.dart';
import 'package:bable2_data_api/src/models/models.dart';
import 'package:cross_file/cross_file.dart';

export 'dto/dto.dart';

abstract class GalleryEntriesApi {
  const GalleryEntriesApi();

  Future<PaginateResult<GalleryEntrySummary>> getGalleryEntries(
    ListGalleryEntriesOptions options,
  );

  Future<GalleryEntry> getGalleryEntry(String id);

  Future<GalleryEntry> createGalleryEntry(
    XFile file,
    CreateGalleryEntry galleryEntry,
  );

  Future<GalleryEntry> updateGalleryEntry(
    String id,
    XFile? file,
    UpdateGalleryEntry galleryEntry,
  );

  Future<void> deleteGalleryEntry(String id);
}
