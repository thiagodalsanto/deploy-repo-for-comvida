import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class CategoryBloodPressureFields extends StatelessWidget {
  const CategoryBloodPressureFields({
    required this.extraFields,
    super.key,
  });

  final DiaryEntryBloodPressure extraFields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    String textWithUnit(String? extraField) {
      if (extraField == null) {
        return '';
      }

      return '$extraField ${l10n.diaryExtraFieldBloodPressureUnitLabel}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailsField(
          title: l10n.diaryExtraFieldSystolicBloodPressureLabel,
          child: Text(
            textWithUnit(extraFields.systolicBloodPressureValue.toString()),
            style: theme.textTheme.titleMedium,
          ),
        ),
        DetailsField(
          title: l10n.diaryExtraFieldDiastolicBloodPressureLabel,
          child: Text(
            textWithUnit(extraFields.diastolicBloodPressureValue.toString()),
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
