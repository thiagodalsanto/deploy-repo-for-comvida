// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_testimonials_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class __RestTestimonialsApi implements _RestTestimonialsApi {
  __RestTestimonialsApi(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<PaginateResult<TestimonialSummary>> getTestimonials(
      ListTestimonialsOptions options) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.addAll(options.toJson());
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<PaginateResult<TestimonialSummary>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              '/testimonials',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = PaginateResult<TestimonialSummary>.fromJson(
      _result.data!,
      (json) => TestimonialSummary.fromJson(json as Map<String, dynamic>),
    );
    return value;
  }

  @override
  Future<Testimonial> getTestimonial(String id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<Testimonial>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              '/testimonials/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = Testimonial.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Testimonial> createTestimonial({
    required List<MultipartFile> cover,
    required List<MultipartFile> video,
    required List<MultipartFile> audio,
    required int type,
    required String name,
    required String summary,
    required String testimonial,
    int? age,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.files.addAll(cover.map((i) => MapEntry('cover', i)));
    _data.files.addAll(video.map((i) => MapEntry('video', i)));
    _data.files.addAll(audio.map((i) => MapEntry('audio', i)));
    _data.fields.add(MapEntry(
      'type',
      type.toString(),
    ));
    _data.fields.add(MapEntry(
      'name',
      name,
    ));
    _data.fields.add(MapEntry(
      'summary',
      summary,
    ));
    _data.fields.add(MapEntry(
      'testimonial',
      testimonial,
    ));
    if (age != null) {
      _data.fields.add(MapEntry(
        'age',
        age.toString(),
      ));
    }
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<Testimonial>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
            .compose(
              _dio.options,
              '/testimonials',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = Testimonial.fromJson(_result.data!);
    return value;
  }

  @override
  Future<Testimonial> updateTestimonial(
    String id, {
    required List<MultipartFile> cover,
    required List<MultipartFile> video,
    required List<MultipartFile> audio,
    required int type,
    required String name,
    required String summary,
    required String testimonial,
    int? age,
    bool? removeVideo,
    bool? removeAudio,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.files.addAll(cover.map((i) => MapEntry('cover', i)));
    _data.files.addAll(video.map((i) => MapEntry('video', i)));
    _data.files.addAll(audio.map((i) => MapEntry('audio', i)));
    _data.fields.add(MapEntry(
      'type',
      type.toString(),
    ));
    _data.fields.add(MapEntry(
      'name',
      name,
    ));
    _data.fields.add(MapEntry(
      'summary',
      summary,
    ));
    _data.fields.add(MapEntry(
      'testimonial',
      testimonial,
    ));
    if (age != null) {
      _data.fields.add(MapEntry(
        'age',
        age.toString(),
      ));
    }
    if (removeVideo != null) {
      _data.fields.add(MapEntry(
        'removeVideo',
        removeVideo.toString(),
      ));
    }
    if (removeAudio != null) {
      _data.fields.add(MapEntry(
        'removeAudio',
        removeAudio.toString(),
      ));
    }
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<Testimonial>(Options(
      method: 'PUT',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
            .compose(
              _dio.options,
              '/testimonials/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = Testimonial.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> deleteTestimonial(String id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    await _dio.fetch<void>(_setStreamType<void>(Options(
      method: 'DELETE',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/testimonials/${id}',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        ))));
  }

  @override
  Future<PaginateResult<TestimonialSummary>> getTestimonialsFavorites(
      ListTestimonialsFavoritesOptions options) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.addAll(options.toJson());
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<PaginateResult<TestimonialSummary>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              '/testimonials/favorites',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = PaginateResult<TestimonialSummary>.fromJson(
      _result.data!,
      (json) => TestimonialSummary.fromJson(json as Map<String, dynamic>),
    );
    return value;
  }

  @override
  Future<TestimonialSummary> addTestimonialFavorite(String id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<TestimonialSummary>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              '/testimonials/favorites/${id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = TestimonialSummary.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> removeTestimonialFavorite(String id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    await _dio.fetch<void>(_setStreamType<void>(Options(
      method: 'DELETE',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/testimonials/favorites/${id}',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        ))));
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
