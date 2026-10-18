import 'package:bable2_data_api/bable2_data_api.dart';

class LinksRepository {
  const LinksRepository({
    required LinksApi linksApi,
  }) : _linksApi = linksApi;

  final LinksApi _linksApi;

  Future<PaginateResult<LinkSummary>> getLinks(
    ListLinksOptions options,
  ) =>
      _linksApi.getLinks(options);

  Future<Link> getLink(String id) => _linksApi.getLink(id);

  Future<Link> createLink(CreateLink link) => _linksApi.createLink(link);

  Future<Link> updateLink(String id, UpdateLink link) =>
      _linksApi.updateLink(id, link);

  Future<void> deleteLink(String id) => _linksApi.deleteLink(id);
}
