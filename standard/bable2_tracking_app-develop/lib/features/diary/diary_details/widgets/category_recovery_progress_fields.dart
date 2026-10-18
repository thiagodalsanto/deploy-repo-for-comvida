import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class CategoryRecoveryProgressFields extends StatelessWidget {
  const CategoryRecoveryProgressFields({
    required this.extraFields,
    super.key,
  });

  final DiaryEntryRecoveryProgress extraFields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailsField(
          title: l10n.diaryExtraFieldProgressLabel,
          child: Text(
            extraFields.progress,
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
