import 'package:json_annotation/json_annotation.dart';

enum DiaryEntryFeedingDifficulty {
  @JsonValue(0)
  foodType,
  @JsonValue(1)
  foodTexture,
  @JsonValue(2)
  portionSize,
  @JsonValue(2)
  swallowingPain,
  @JsonValue(4)
  timeToEat,
  @JsonValue(5)
  choking,
}
