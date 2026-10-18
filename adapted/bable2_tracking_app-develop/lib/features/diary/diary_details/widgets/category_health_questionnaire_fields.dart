import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_depression_severity_text.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_health_questionnaire_options_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class CategoryHealthQuestionnaireFields extends StatelessWidget {
  const CategoryHealthQuestionnaireFields({
    required this.extraFields,
    super.key,
  });

  final DiaryEntryHealthQuestionnaireResponse extraFields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailsField(
          title: l10n.diaryExtraFieldDepressionSeverityLabel,
          child: DiaryEntryDepressionSeverityText(
            depressionSeverity: extraFields.depressionSeverity,
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsFieldColumn(
          title: '1. ${l10n.diaryHealthQuestionnaireQuestionOne}',
          child: DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: extraFields.questionOne,
            prefixText: '${l10n.labelAnswer}: ',
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsFieldColumn(
          title: '2. ${l10n.diaryHealthQuestionnaireQuestionTwo}',
          child: DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: extraFields.questionTwo,
            prefixText: '${l10n.labelAnswer}: ',
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsFieldColumn(
          title: '3. ${l10n.diaryHealthQuestionnaireQuestionThree}',
          child: DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: extraFields.questionThree,
            prefixText: '${l10n.labelAnswer}: ',
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsFieldColumn(
          title: '4. ${l10n.diaryHealthQuestionnaireQuestionFour}',
          child: DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: extraFields.questionFour,
            prefixText: '${l10n.labelAnswer}: ',
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsFieldColumn(
          title: '5. ${l10n.diaryHealthQuestionnaireQuestionFive}',
          child: DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: extraFields.questionFive,
            prefixText: '${l10n.labelAnswer}: ',
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsFieldColumn(
          title: '6. ${l10n.diaryHealthQuestionnaireQuestionSix}',
          child: DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: extraFields.questionSix,
            prefixText: '${l10n.labelAnswer}: ',
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsFieldColumn(
          title: '7. ${l10n.diaryHealthQuestionnaireQuestionSeven}',
          child: DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: extraFields.questionSeven,
            prefixText: '${l10n.labelAnswer}: ',
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsFieldColumn(
          title: '8. ${l10n.diaryHealthQuestionnaireQuestionEight}',
          child: DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: extraFields.questionEight,
            prefixText: '${l10n.labelAnswer}: ',
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsFieldColumn(
          title: '9. ${l10n.diaryHealthQuestionnaireQuestionNine}',
          child: DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: extraFields.questionNine,
            prefixText: '${l10n.labelAnswer}: ',
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
