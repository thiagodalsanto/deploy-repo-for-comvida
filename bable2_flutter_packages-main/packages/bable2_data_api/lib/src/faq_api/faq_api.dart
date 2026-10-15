import 'package:bable2_data_api/src/faq_api/dto/dto.dart';
import 'package:bable2_data_api/src/models/models.dart';

export 'dto/dto.dart';

abstract class FaqApi {
  const FaqApi();

  Future<PaginateResult<FaqSummary>> getFaqs(
    ListFaqOptions options,
  );

  Future<Faq> getFaq(String id);

  Future<Faq> createFaq(CreateFaq faq);

  Future<Faq> updateFaq(String id, UpdateFaq faq);

  Future<void> deleteFaq(String id);
}
