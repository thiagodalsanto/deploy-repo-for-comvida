import 'package:bable2_data_api/bable2_data_api.dart';

class GlossaryRepository {
  const GlossaryRepository({
    required GlossaryApi glossaryApi,
  }) : _glossaryApi = glossaryApi;

  final GlossaryApi _glossaryApi;

  Future<PaginateResult<GlossarySummary>> getGlossaries(
    ListGlossaryOptions options,
  ) =>
      _glossaryApi.getGlossaries(options);

  Future<Glossary> getGlossary(String id) => _glossaryApi.getGlossary(id);

  Future<Glossary> createGlossary(CreateGlossary glossary) =>
      _glossaryApi.createGlossary(glossary);

  Future<Glossary> updateGlossary(String id, UpdateGlossary glossary) =>
      _glossaryApi.updateGlossary(id, glossary);

  Future<void> deleteGlossary(String id) => _glossaryApi.deleteGlossary(id);
}
