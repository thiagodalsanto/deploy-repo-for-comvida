import 'package:json_annotation/json_annotation.dart';

enum SurvivorAutonomyLevel {
  @JsonValue(0)
  symptomsWithoutSignificantDisability,
  @JsonValue(1)
  mildDisability,
  @JsonValue(2)
  moderateDisability,
  @JsonValue(3)
  majorDisability,
  @JsonValue(4)
  severeDisability,
}
