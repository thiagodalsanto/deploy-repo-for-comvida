import 'package:json_annotation/json_annotation.dart';

enum UserGender {
  @JsonValue(0)
  male,
  @JsonValue(1)
  female,
  @JsonValue(2)
  other,
}
