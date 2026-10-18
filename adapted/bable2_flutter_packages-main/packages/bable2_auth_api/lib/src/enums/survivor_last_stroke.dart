import 'package:json_annotation/json_annotation.dart';

enum SurvivorLastStroke {
  @JsonValue(0)
  lessThan1Month,
  @JsonValue(1)
  lessThan3Months,
  @JsonValue(2)
  lessThan6Months,
  @JsonValue(3)
  lessThan1Year,
  @JsonValue(4)
  lessThan2Years,
  @JsonValue(5)
  moreThan2Years,
}
