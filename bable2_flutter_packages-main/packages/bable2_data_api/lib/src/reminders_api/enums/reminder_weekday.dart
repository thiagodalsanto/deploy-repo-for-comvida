import 'package:json_annotation/json_annotation.dart';

enum ReminderWeekday {
  @JsonValue(0)
  sunday,
  @JsonValue(1)
  monday,
  @JsonValue(2)
  tuesday,
  @JsonValue(3)
  wednesday,
  @JsonValue(4)
  thursday,
  @JsonValue(5)
  friday,
  @JsonValue(6)
  saturday,
}
