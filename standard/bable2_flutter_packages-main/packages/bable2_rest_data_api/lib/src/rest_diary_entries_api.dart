import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:http_parser/http_parser.dart';
import 'package:retrofit/retrofit.dart';

part 'rest_diary_entries_api.g.dart';

class RestDiaryEntriesApi extends DiaryEntriesApi {
  RestDiaryEntriesApi(
    Dio dio, {
    required String baseUrl,
  }) : _restDiaryEntriesApi = _RestDiaryEntriesApi(dio, baseUrl: baseUrl);

  final _RestDiaryEntriesApi _restDiaryEntriesApi;

  @override
  Future<PaginateResult<DiaryEntrySummary>> getDiaryEntries(
    ListDiaryEntriesOptions options,
  ) =>
      _restDiaryEntriesApi.getDiaryEntries(options);

  @override
  Future<DiaryEntry> getDiaryEntry(String id) =>
      _restDiaryEntriesApi.getDiaryEntry(id);

  @override
  Future<DiaryEntry> createDiaryEntry(CreateDiaryEntry diaryEntry) =>
      _restDiaryEntriesApi.createDiaryEntry(diaryEntry);

  @override
  Future<DiaryEntry> updateDiaryEntry(String id, UpdateDiaryEntry diaryEntry) =>
      _restDiaryEntriesApi.updateDiaryEntry(id, diaryEntry);

  @override
  Future<void> deleteDiaryEntry(String id) =>
      _restDiaryEntriesApi.deleteDiaryEntry(id);

  @override
  Future<void> createDiaryEntryAttachment(
    String id,
    List<XFile> files,
  ) async {
    final multiPartFilesFutures = files.map(
      (file) async {
        MediaType? contentType;
        if (file.mimeType != null) {
          contentType = MediaType.parse(file.mimeType!);
        }

        final fileBytes = await file.readAsBytes();
        return MultipartFile.fromBytes(
          fileBytes,
          filename: file.name,
          contentType: contentType,
        );
      },
    ).toList();
    final multiPartFiles = await Future.wait(multiPartFilesFutures);
    return _restDiaryEntriesApi.createDiaryEntryAttachment(id, multiPartFiles);
  }

  @override
  Future<void> deleteDiaryEntryAttachment(String id, String attachmentId) =>
      _restDiaryEntriesApi.deleteDiaryEntryAttachment(id, attachmentId);
}

@RestApi()
abstract class _RestDiaryEntriesApi {
  factory _RestDiaryEntriesApi(Dio dio, {required String baseUrl}) =
      __RestDiaryEntriesApi;

  @GET('/diary-entries')
  Future<PaginateResult<DiaryEntrySummary>> getDiaryEntries(
    @Queries() ListDiaryEntriesOptions options,
  );

  @GET('/diary-entries/{id}')
  Future<DiaryEntry> getDiaryEntry(@Path() String id);

  @POST('/diary-entries')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<DiaryEntry> createDiaryEntry(@Body() CreateDiaryEntry diaryEntry);

  @PUT('/diary-entries/{id}')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<DiaryEntry> updateDiaryEntry(
    @Path() String id,
    @Body() UpdateDiaryEntry diaryEntry,
  );

  @DELETE('/diary-entries/{id}')
  Future<void> deleteDiaryEntry(@Path() String id);

  @POST('/diary-entries/{id}/attachments')
  @MultiPart()
  Future<void> createDiaryEntryAttachment(
    @Path() String id,
    @Part() List<MultipartFile> files,
  );

  @DELETE('/diary-entries/{id}/attachments/{attachmentId}')
  Future<void> deleteDiaryEntryAttachment(
    @Path() String id,
    @Path() String attachmentId,
  );
}
