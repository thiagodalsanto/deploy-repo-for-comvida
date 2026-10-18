// This file is "main.dart"
import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginate_result.freezed.dart';
part 'paginate_result.g.dart';

@Freezed(
  genericArgumentFactories: true,
  toJson: false,
)
class PaginateResult<T> with _$PaginateResult<T> {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: false,
    explicitToJson: true,
    genericArgumentFactories: true,
  )
  const factory PaginateResult({
    required List<T> docs,
    required int totalDocs,
    required int limit,
    required bool hasPrevPage,
    required bool hasNextPage,
    required int totalPages,
    required int offset,
    required int pagingCounter,
    int? page,
    int? prevPage,
    int? nextPage,
  }) = _PaginateResult;

  factory PaginateResult.fromJson(
    Map<String, Object?> json,
    T Function(Object?) fromJsonT,
  ) =>
      _$PaginateResultFromJson(json, fromJsonT);
}
