import 'package:json_annotation/json_annotation.dart';

enum UserAgeGroup {
  @JsonValue(0)
  lessThan21,
  @JsonValue(1)
  between21And30,
  @JsonValue(2)
  between31And40,
  @JsonValue(3)
  between41And50,
  @JsonValue(4)
  between51And60,
  @JsonValue(5)
  between61And70,
  @JsonValue(6)
  between71And80,
  @JsonValue(7)
  moreThan80,
}
