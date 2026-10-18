import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_feeding_difficulty_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';

class CategoryFeedingFields extends StatelessWidget {
  const CategoryFeedingFields({
    required this.extraFields,
    super.key,
  });

  final DiaryEntryFeeding extraFields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailsField(
          title: l10n.diaryExtraFieldFeedingDifficultyLabel,
          child: DiaryEntryFeedingDifficultyText(
            feedingDifficulty: extraFields.feedingDifficulty,
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
