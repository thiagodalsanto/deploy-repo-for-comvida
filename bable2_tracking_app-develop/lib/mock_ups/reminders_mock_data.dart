import 'package:bable2_data_api/bable2_data_api.dart';

final remindersListMockData = <ReminderSummary>[
  ReminderSummary(
    id: 'reminder-1',
    category: ReminderCategory.medicationIntake,
    createdAt: DateTime(2026, 1, 11),
  ),
  ReminderSummary(
    id: 'reminder-2',
    category: ReminderCategory.bloodPressureMeasurement,
    createdAt: DateTime(2026, 1, 10),
  ),
  ReminderSummary(
    id: 'reminder-3',
    category: ReminderCategory.doctorAppointment,
    createdAt: DateTime(2026, 1, 9),
  ),
];
