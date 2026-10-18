import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class DiaryEntryFatigueStateText extends StatelessWidget {
  const DiaryEntryFatigueStateText({
    required this.fatigueState,
    super.key,
    this.prefixText,
    this.style,
    this.maxLines,
    this.softWrap,
    this.overflow,
  });

  final DiaryEntryFatigueState fatigueState;
  final String? prefixText;
  final TextStyle? style;
  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String fatigueStateToString() {
      switch (fatigueState) {
        case DiaryEntryFatigueState.notTired:
          return l10n.diaryFatigueStateNotTired;
        case DiaryEntryFatigueState.littleTired:
          return l10n.diaryFatigueStateLittleTired;
        case DiaryEntryFatigueState.moderatelyTired:
          return l10n.diaryFatigueStateModeratelyTired;
        case DiaryEntryFatigueState.veryTired:
          return l10n.diaryFatigueStateVeryTired;
        case DiaryEntryFatigueState.deadTired:
          return l10n.diaryFatigueStateDeadTired;
      }
    }

    return Text(
      '${prefixText ?? ''}${fatigueStateToString()}',
      style: style,
      maxLines: maxLines,
      softWrap: softWrap,
      overflow: overflow,
    );
  }
}
