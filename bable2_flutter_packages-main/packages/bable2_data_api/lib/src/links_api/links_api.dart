import 'package:bable2_data_api/src/links_api/dto/dto.dart';
import 'package:bable2_data_api/src/models/models.dart';

export 'dto/dto.dart';

abstract class LinksApi {
  const LinksApi();

  Future<PaginateResult<LinkSummary>> getLinks(
    ListLinksOptions options,
  );

  Future<Link> getLink(String id);

  Future<Link> createLink(CreateLink link);

  Future<Link> updateLink(
    String id,
    UpdateLink link,
  );

  Future<void> deleteLink(String id);
}
