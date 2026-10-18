import 'package:json_annotation/json_annotation.dart';

enum DiaryEntryHealthQuestionnaireOptions {
  @JsonValue(0)
  notAtAll,
  @JsonValue(1)
  severalDays,
  @JsonValue(2)
  moreThanHalfTheDays,
  @JsonValue(3)
  nearlyEveryDay,
}
