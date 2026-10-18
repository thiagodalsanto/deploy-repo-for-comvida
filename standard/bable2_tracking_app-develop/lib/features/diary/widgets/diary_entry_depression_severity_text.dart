import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class DiaryEntryDepressionSeverityText extends StatelessWidget {
  const DiaryEntryDepressionSeverityText({
    required this.depressionSeverity,
    super.key,
    this.prefixText,
    this.style,
    this.maxLines,
    this.softWrap,
    this.overflow,
  });

  final DiaryEntryDepressionSeverity depressionSeverity;
  final String? prefixText;
  final TextStyle? style;
  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String depressionSeverityToString() {
      switch (depressionSeverity) {
        case DiaryEntryDepressionSeverity.minimal:
          return l10n.diaryDepressionSeverityMinimal;
        case DiaryEntryDepressionSeverity.mild:
          return l10n.diaryDepressionSeverityMild;
        case DiaryEntryDepressionSeverity.moderate:
          return l10n.diaryDepressionSeverityModerate;
        case DiaryEntryDepressionSeverity.moderatelySevere:
          return l10n.diaryDepressionSeverityModeratelySevere;
        case DiaryEntryDepressionSeverity.severe:
          return l10n.diaryDepressionSeveritySevere;
      }
    }

    return Text(
      '${prefixText ?? ''}${depressionSeverityToString()}',
      style: style,
      maxLines: maxLines,
      softWrap: softWrap,
      overflow: overflow,
    );
  }
}
