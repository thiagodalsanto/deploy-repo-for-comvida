import 'package:json_annotation/json_annotation.dart';

enum TestimonialType {
  @JsonValue(0)
  survivor,
  @JsonValue(1)
  caregiver,
}
