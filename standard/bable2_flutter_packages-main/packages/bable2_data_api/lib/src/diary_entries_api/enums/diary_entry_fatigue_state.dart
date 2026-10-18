import 'package:json_annotation/json_annotation.dart';

enum DiaryEntryFatigueState {
  @JsonValue(0)
  notTired,
  @JsonValue(1)
  littleTired,
  @JsonValue(2)
  moderatelyTired,
  @JsonValue(3)
  veryTired,
  @JsonValue(4)
  deadTired,
}
