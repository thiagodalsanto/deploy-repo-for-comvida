import 'package:azlistview/azlistview.dart';
import 'package:bable2_data_api/bable2_data_api.dart';

class GlossarySummarySuspensionBean extends ISuspensionBean {
  GlossarySummarySuspensionBean({
    required this.id,
    required this.term,
    required this.createdAt,
    this.updatedAt,
    this.tagIndex,
  });

  GlossarySummarySuspensionBean.fromGlossarySummary(
    GlossarySummary glossarySummary,
  )   : id = glossarySummary.id,
        term = glossarySummary.term,
        createdAt = glossarySummary.createdAt,
        updatedAt = glossarySummary.updatedAt;

  String id;
  String term;
  DateTime createdAt;
  DateTime? updatedAt;

  String? tagIndex;

  @override
  String getSuspensionTag() => tagIndex!;
}
