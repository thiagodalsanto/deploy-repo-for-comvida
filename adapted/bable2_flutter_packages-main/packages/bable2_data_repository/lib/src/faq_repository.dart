import 'package:bable2_data_api/bable2_data_api.dart';

class FaqRepository {
  const FaqRepository({
    required FaqApi faqApi,
  }) : _faqApi = faqApi;

  final FaqApi _faqApi;

  Future<PaginateResult<FaqSummary>> getFaqs(
    ListFaqOptions options,
  ) =>
      _faqApi.getFaqs(options);

  Future<Faq> getFaq(String id) => _faqApi.getFaq(id);

  Future<Faq> createFaq(CreateFaq faq) => _faqApi.createFaq(faq);

  Future<Faq> updateFaq(String id, UpdateFaq faq) => _faqApi.updateFaq(id, faq);

  Future<void> deleteFaq(String id) => _faqApi.deleteFaq(id);
}
