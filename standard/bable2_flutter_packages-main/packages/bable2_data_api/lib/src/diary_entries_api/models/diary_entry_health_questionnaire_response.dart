import 'package:bable2_data_api/src/diary_entries_api/enums/enums.dart';
import 'package:bable2_data_api/src/diary_entries_api/models/diary_entry_health_questionnaire.dart';

abstract class DiaryEntryHealthQuestionnaireResponse
    extends DiaryEntryHealthQuestionnaire {
  int get totalScore;
  DiaryEntryDepressionSeverity get depressionSeverity;
}
