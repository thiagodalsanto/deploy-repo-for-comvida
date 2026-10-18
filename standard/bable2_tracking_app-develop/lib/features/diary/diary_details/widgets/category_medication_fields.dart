import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class CategoryMedicationFields extends StatelessWidget {
  const CategoryMedicationFields({
    required this.extraFields,
    super.key,
  });

  final DiaryEntryMedicationIntake extraFields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailsField(
          title: l10n.diaryExtraFieldDrugNameLabel,
          child: Text(
            extraFields.drugName,
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsField(
          title: l10n.diaryExtraFieldDrugTakenLabel,
          child: Text(
            extraFields.drugTaken == null
                ? ''
                : extraFields.drugTaken ?? false
                    ? l10n.labelYes
                    : l10n.labelNo,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
