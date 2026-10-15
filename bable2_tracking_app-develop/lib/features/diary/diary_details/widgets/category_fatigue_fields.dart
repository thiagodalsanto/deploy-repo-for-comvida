import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_fatigue_state_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class CategoryFatigueFields extends StatelessWidget {
  const CategoryFatigueFields({
    required this.extraFields,
    super.key,
  });

  final DiaryEntryFatigue extraFields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailsField(
          title: l10n.diaryExtraFieldFatigueStateLabel,
          child: DiaryEntryFatigueStateText(
            fatigueState: extraFields.fatigueState,
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
