import 'package:freezed_annotation/freezed_annotation.dart';

part 'link_summary.freezed.dart';
part 'link_summary.g.dart';

@Freezed(
  toJson: false,
)
class LinkSummary with _$LinkSummary {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory LinkSummary({
    required String id,
    required int order,
    required String title,
    required String description,
    required String url,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _LinkSummary;

  factory LinkSummary.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$LinkSummaryFromJson(json);
}
