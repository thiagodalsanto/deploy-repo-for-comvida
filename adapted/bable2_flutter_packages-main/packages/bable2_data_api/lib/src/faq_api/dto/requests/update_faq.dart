import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_faq.freezed.dart';
part 'update_faq.g.dart';

@Freezed(
  toJson: true,
)
class UpdateFaq with _$UpdateFaq {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
    createFactory: false,
  )
  const factory UpdateFaq({
    required int order,
    required String question,
    required String answer,
  }) = _UpdateFaq;
}
