import 'package:freezed_annotation/freezed_annotation.dart';

part 'glossary_external_resource.freezed.dart';
part 'glossary_external_resource.g.dart';

@freezed
class GlossaryExternalResource with _$GlossaryExternalResource {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    includeIfNull: false,
  )
  const factory GlossaryExternalResource({
    required String title,
    required String url,
  }) = _GlossaryExternalResource;

  factory GlossaryExternalResource.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GlossaryExternalResourceFromJson(json);
}
