import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class DiaryEntryHealthQuestionnaireOptionsText extends StatelessWidget {
  const DiaryEntryHealthQuestionnaireOptionsText({
    required this.healthQuestionnaireOptions,
    super.key,
    this.prefixText,
    this.style,
    this.maxLines,
    this.softWrap,
    this.overflow,
  });

  final DiaryEntryHealthQuestionnaireOptions healthQuestionnaireOptions;
  final String? prefixText;
  final TextStyle? style;
  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String healthQuestionnaireOptionsToString() {
      switch (healthQuestionnaireOptions) {
        case DiaryEntryHealthQuestionnaireOptions.notAtAll:
          return l10n.diaryHealthQuestionnaireOptionNotAtAll;
        case DiaryEntryHealthQuestionnaireOptions.severalDays:
          return l10n.diaryHealthQuestionnaireOptionSeveralDays;
        case DiaryEntryHealthQuestionnaireOptions.moreThanHalfTheDays:
          return l10n.diaryHealthQuestionnaireOptionMoreThanHaldTheDays;
        case DiaryEntryHealthQuestionnaireOptions.nearlyEveryDay:
          return l10n.diaryHealthQuestionnaireOptionNearlyEveryDay;
      }
    }

    return Text(
      '${prefixText ?? ''}${healthQuestionnaireOptionsToString()}',
      style: style,
      maxLines: maxLines,
      softWrap: softWrap,
      overflow: overflow,
    );
  }
}
