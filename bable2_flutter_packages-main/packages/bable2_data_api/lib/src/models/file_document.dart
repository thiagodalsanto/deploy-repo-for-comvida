import 'package:freezed_annotation/freezed_annotation.dart';

part 'file_document.freezed.dart';
part 'file_document.g.dart';

@Freezed(
  toJson: false,
)
class FileDocument with _$FileDocument {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
  )
  const factory FileDocument({
    required String id,
    required String filename,
    required DateTime createdAt,
    String? originalFilename,
    String? encoding,
    String? mimetype,
    int? size,
    DateTime? updatedAt,
  }) = _FileDocument;

  factory FileDocument.fromJson(Map<String, Object?> json) =>
      _$FileDocumentFromJson(json);
}
