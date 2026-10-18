import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class CategorySymptomsFields extends StatelessWidget {
  const CategorySymptomsFields({
    required this.extraFields,
    super.key,
  });

  final DiaryEntrySymptom extraFields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailsField(
          title: l10n.diaryExtraFieldSymptomLabel,
          child: Text(
            extraFields.symptom,
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsField(
          title: l10n.diaryExtraFieldStartDateLabel,
          child: DateFormatText(
            dateTime: extraFields.startDate,
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
