import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/arb/app_localizations.dart';

String reminderCategoryToString(
  AppLocalizations l10n,
  ReminderCategory category,
) {
  switch (category) {
    case ReminderCategory.medicationIntake:
      return l10n.remindersCategoryMedicationIntake;
    case ReminderCategory.bloodPressureMeasurement:
      return l10n.remindersCategoryBloodPressureMeasurement;
    case ReminderCategory.fatigueState:
      return l10n.remindersCategoryFatigueState;
    case ReminderCategory.recoveryProgress:
      return l10n.remindersCategoryRecoveryProgress;
    case ReminderCategory.feeding:
      return l10n.remindersCategoryFeeding;
    case ReminderCategory.doctorAppointment:
      return l10n.remindersCategoryDoctorAppointment;
    case ReminderCategory.healthQuestionnaire:
      return l10n.remindersCategoryHealthQuestionnaire;
  }
}
