import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class DiaryEntryCategoryText extends StatelessWidget {
  const DiaryEntryCategoryText({
    required this.category,
    super.key,
    this.style,
  });

  final DiaryEntryCategory category;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String categoryToString() {
      switch (category) {
        case DiaryEntryCategory.conquest:
          return l10n.diaryCategoryConquest;
        case DiaryEntryCategory.symptom:
          return l10n.diaryCategorySymptom;
        case DiaryEntryCategory.speakingAbility:
          return l10n.diaryCategorySpeakingAbility;
        case DiaryEntryCategory.motorAbility:
          return l10n.diaryCategoryMotorAbility;
        case DiaryEntryCategory.goalStage:
          return l10n.diaryCategoryGoalStage;
        case DiaryEntryCategory.medicationIntake:
          return l10n.diaryCategoryMedicationIntake;
        case DiaryEntryCategory.bloodPressureMeasurement:
          return l10n.diaryCategoryBloodPressureMeasurement;
        case DiaryEntryCategory.fatigueState:
          return l10n.diaryCategoryFatigueState;
        case DiaryEntryCategory.recoveryProgress:
          return l10n.diaryCategoryRecoveryProgress;
        case DiaryEntryCategory.feeding:
          return l10n.diaryCategoryFeeding;
        case DiaryEntryCategory.healthQuestionnaire:
          return l10n.diaryCategoryHealthQuestionnaire;
      }
    }

    return Text(categoryToString(), style: style);
  }
}
