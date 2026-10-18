import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:cross_file/cross_file.dart';

class DiaryEntriesRepository {
  const DiaryEntriesRepository({
    required DiaryEntriesApi diaryEntriesApi,
  }) : _diaryEntriesApi = diaryEntriesApi;

  final DiaryEntriesApi _diaryEntriesApi;

  Future<PaginateResult<DiaryEntrySummary>> getDiaryEntries(
    ListDiaryEntriesOptions options,
  ) =>
      _diaryEntriesApi.getDiaryEntries(options);

  Future<DiaryEntry> getDiaryEntry(String id) =>
      _diaryEntriesApi.getDiaryEntry(id);

  Future<DiaryEntry> createDiaryEntry(CreateDiaryEntry diaryEntry) =>
      _diaryEntriesApi.createDiaryEntry(diaryEntry);

  Future<DiaryEntry> updateDiaryEntry(String id, UpdateDiaryEntry diaryEntry) =>
      _diaryEntriesApi.updateDiaryEntry(id, diaryEntry);

  Future<void> deleteDiaryEntry(String id) =>
      _diaryEntriesApi.deleteDiaryEntry(id);

  Future<void> createDiaryEntryAttachment(String id, List<XFile> files) =>
      _diaryEntriesApi.createDiaryEntryAttachment(id, files);

  Future<void> deleteDiaryEntryAttachment(String id, String attachmentId) =>
      _diaryEntriesApi.deleteDiaryEntryAttachment(id, attachmentId);
}
