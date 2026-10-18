import 'package:bable2_data_api/src/diary_entries_api/dto/dto.dart';
import 'package:bable2_data_api/src/models/models.dart';
import 'package:cross_file/cross_file.dart';

export 'dto/dto.dart';
export 'enums/enums.dart';
export 'models/models.dart';

abstract class DiaryEntriesApi {
  const DiaryEntriesApi();

  Future<PaginateResult<DiaryEntrySummary>> getDiaryEntries(
    ListDiaryEntriesOptions options,
  );

  Future<DiaryEntry> getDiaryEntry(String id);

  Future<DiaryEntry> createDiaryEntry(CreateDiaryEntry diaryEntry);

  Future<DiaryEntry> updateDiaryEntry(String id, UpdateDiaryEntry diaryEntry);

  Future<void> deleteDiaryEntry(String id);

  Future<void> createDiaryEntryAttachment(String id, List<XFile> files);

  Future<void> deleteDiaryEntryAttachment(String id, String attachmentId);
}
