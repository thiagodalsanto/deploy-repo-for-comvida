import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class CategoryMedicationFields extends StatelessWidget {
  const CategoryMedicationFields({
    required this.extraFields,
    super.key,
  });

  final ReminderMedicationIntake extraFields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailsField(
          title: l10n.remindersExtraFieldDrugNameLabel,
          child: Text(
            extraFields.drugName,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        DetailsField(
          title: l10n.remindersExtraFieldNotesLabel,
          child: Text(
            extraFields.notes?.toString() ?? '',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
