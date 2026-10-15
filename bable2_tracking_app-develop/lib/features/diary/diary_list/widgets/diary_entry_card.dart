import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_depression_severity_text.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_feeding_difficulty_text.dart';
import 'package:bable2_tracking_app/features/diary/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter/material.dart';
import 'package:timeago_flutter/timeago_flutter.dart';

class DiaryEntryCard extends StatelessWidget {
  const DiaryEntryCard({
    required this.category,
    required this.isManualEntry,
    required this.createdAt,
    super.key,
    this.entry,
    this.onPressed,
  });

  final DiaryEntryCategory category;
  final String? entry;
  final bool isManualEntry;
  final DateTime createdAt;
  final VoidCallback? onPressed;

  Widget? _buildEntryText(BuildContext context) {
    final l10n = context.l10n;

    Widget? entryText;
    if (category == DiaryEntryCategory.fatigueState) {
      final index = int.tryParse(entry!);
      if (index != null) {
        final fatigueState = DiaryEntryFatigueState.values[index];
        entryText = DiaryEntryFatigueStateText(
          fatigueState: fatigueState,
          prefixText: '${l10n.diaryFieldEntryLabel}: ',
          style: Theme.of(context).textTheme.bodySmall,
          maxLines: 2,
          softWrap: true,
          overflow: TextOverflow.ellipsis,
        );
      }
    } else if (category == DiaryEntryCategory.feeding) {
      final index = int.tryParse(entry!);
      if (index != null) {
        final feedingDifficulty = DiaryEntryFeedingDifficulty.values[index];
        entryText = DiaryEntryFeedingDifficultyText(
          feedingDifficulty: feedingDifficulty,
          prefixText: '${l10n.diaryFieldEntryLabel}: ',
          style: Theme.of(context).textTheme.bodySmall,
          maxLines: 2,
          softWrap: true,
          overflow: TextOverflow.ellipsis,
        );
      }
    } else if (category == DiaryEntryCategory.healthQuestionnaire) {
      final index = int.tryParse(entry!);
      if (index != null) {
        final depressionSeverity = DiaryEntryDepressionSeverity.values[index];
        entryText = DiaryEntryDepressionSeverityText(
          depressionSeverity: depressionSeverity,
          prefixText: '${l10n.diaryFieldEntryLabel}: ',
          style: Theme.of(context).textTheme.bodySmall,
          maxLines: 2,
          softWrap: true,
          overflow: TextOverflow.ellipsis,
        );
      }
    } else if (entry != null) {
      entryText = Text(
        '${l10n.diaryFieldEntryLabel}: $entry',
        style: Theme.of(context).textTheme.bodySmall,
        maxLines: 2,
        softWrap: true,
        overflow: TextOverflow.ellipsis,
      );
    }
    return entryText;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final appLocale = Localizations.localeOf(context);

    final entryText = _buildEntryText(context);

    return AssistiveUITaskCard(
      actionBarText: l10n.labelPressForDetails,
      actionBarColor: Theme.of(context).colorScheme.background,
      actionBarIcon: Icons.arrow_forward_ios,
      actionBarOnPressed: onPressed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DiaryEntryCategoryText(category: category, style: Theme.of(context).textTheme.titleLarge),
          Divider(height: 32, color: Theme.of(context).colorScheme.onSurface),
          if (entryText != null) ...[entryText, const SizedBox(height: 8)],
          Timeago(
            builder: (_, value) =>
                Text(l10n.labelCreatedAgo(value), style: Theme.of(context).textTheme.bodySmall),
            date: createdAt,
            locale: appLocale.languageCode,
          ),
        ],
      ),
    );
  }
}
