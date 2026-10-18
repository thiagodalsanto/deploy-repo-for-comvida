import 'package:freezed_annotation/freezed_annotation.dart';

part 'faq.freezed.dart';
part 'faq.g.dart';

@Freezed(
  toJson: false,
)
class Faq with _$Faq {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory Faq({
    required String id,
    required int order,
    required String question,
    required String answer,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Faq;

  factory Faq.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$FaqFromJson(json);
}
