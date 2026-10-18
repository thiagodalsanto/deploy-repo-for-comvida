import 'package:json_annotation/json_annotation.dart';

enum DiaryEntryType {
  @JsonValue(0)
  manual,
  @JsonValue(1)
  reminder,
  @JsonValue(2)
  goal,
}
