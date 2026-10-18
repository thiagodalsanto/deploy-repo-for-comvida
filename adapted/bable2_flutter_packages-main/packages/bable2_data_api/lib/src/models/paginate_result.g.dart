// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginate_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaginateResultImpl<T> _$$PaginateResultImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    _$PaginateResultImpl<T>(
      docs: (json['docs'] as List<dynamic>).map(fromJsonT).toList(),
      totalDocs: json['total_docs'] as int,
      limit: json['limit'] as int,
      hasPrevPage: json['has_prev_page'] as bool,
      hasNextPage: json['has_next_page'] as bool,
      totalPages: json['total_pages'] as int,
      offset: json['offset'] as int,
      pagingCounter: json['paging_counter'] as int,
      page: json['page'] as int?,
      prevPage: json['prev_page'] as int?,
      nextPage: json['next_page'] as int?,
    );
