import 'package:freezed_annotation/freezed_annotation.dart';

part 'link.freezed.dart';
part 'link.g.dart';

@Freezed(
  toJson: false,
)
class Link with _$Link {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory Link({
    required String id,
    required int order,
    required String title,
    required String description,
    required String url,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Link;

  factory Link.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$LinkFromJson(json);
}
