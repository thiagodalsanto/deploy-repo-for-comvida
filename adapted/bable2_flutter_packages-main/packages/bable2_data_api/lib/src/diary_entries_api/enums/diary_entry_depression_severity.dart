import 'package:json_annotation/json_annotation.dart';

enum DiaryEntryDepressionSeverity {
  @JsonValue(0)
  minimal,
  @JsonValue(1)
  mild,
  @JsonValue(2)
  moderate,
  @JsonValue(3)
  moderatelySevere,
  @JsonValue(4)
  severe,
}
