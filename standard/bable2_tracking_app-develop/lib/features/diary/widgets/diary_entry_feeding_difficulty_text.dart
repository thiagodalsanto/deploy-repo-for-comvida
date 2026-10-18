import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class DiaryEntryFeedingDifficultyText extends StatelessWidget {
  const DiaryEntryFeedingDifficultyText({
    required this.feedingDifficulty,
    super.key,
    this.prefixText,
    this.style,
    this.maxLines,
    this.softWrap,
    this.overflow,
  });

  final DiaryEntryFeedingDifficulty feedingDifficulty;
  final String? prefixText;
  final TextStyle? style;
  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String feedingDifficultyToString() {
      switch (feedingDifficulty) {
        case DiaryEntryFeedingDifficulty.foodType:
          return l10n.diaryFeedingDifficultyFoodType;
        case DiaryEntryFeedingDifficulty.foodTexture:
          return l10n.diaryFeedingDifficultyTypeTexture;
        case DiaryEntryFeedingDifficulty.portionSize:
          return l10n.diaryFeedingDifficultyPortionSize;
        case DiaryEntryFeedingDifficulty.swallowingPain:
          return l10n.diaryFeedingDifficultySwallowingPain;
        case DiaryEntryFeedingDifficulty.timeToEat:
          return l10n.diaryFeedingDifficultyTimeToEat;
        case DiaryEntryFeedingDifficulty.choking:
          return l10n.diaryFeedingDifficultyChoking;
      }
    }

    return Text(
      '${prefixText ?? ''}${feedingDifficultyToString()}',
      style: style,
      maxLines: maxLines,
      softWrap: softWrap,
      overflow: overflow,
    );
  }
}
