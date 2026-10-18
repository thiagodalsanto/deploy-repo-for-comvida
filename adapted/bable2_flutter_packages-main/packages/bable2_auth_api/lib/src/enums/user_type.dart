import 'package:json_annotation/json_annotation.dart';

enum UserType {
  @JsonValue(0)
  survivor,
  @JsonValue(1)
  caregiver,
  @JsonValue(2)
  professional,
  @JsonValue(3)
  admin,
}
