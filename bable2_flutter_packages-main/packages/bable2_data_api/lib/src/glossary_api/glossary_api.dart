import 'package:bable2_data_api/src/glossary_api/dto/dto.dart';
import 'package:bable2_data_api/src/models/models.dart';

export 'dto/dto.dart';

abstract class GlossaryApi {
  const GlossaryApi();

  Future<PaginateResult<GlossarySummary>> getGlossaries(
    ListGlossaryOptions options,
  );

  Future<Glossary> getGlossary(String id);

  Future<Glossary> createGlossary(CreateGlossary glossary);

  Future<Glossary> updateGlossary(String id, UpdateGlossary glossary);

  Future<void> deleteGlossary(String id);
}
