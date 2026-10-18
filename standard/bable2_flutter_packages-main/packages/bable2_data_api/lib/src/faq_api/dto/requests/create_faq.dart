import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_faq.freezed.dart';
part 'create_faq.g.dart';

@Freezed(
  toJson: true,
)
class CreateFaq with _$CreateFaq {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory CreateFaq({
    required int order,
    required String question,
    required String answer,
  }) = _CreateFaq;
}
