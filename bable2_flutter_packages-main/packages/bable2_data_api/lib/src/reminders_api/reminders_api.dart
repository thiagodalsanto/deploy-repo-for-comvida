import 'package:bable2_data_api/src/models/models.dart';
import 'package:bable2_data_api/src/reminders_api/dto/dto.dart';

export 'dto/dto.dart';
export 'enums/enums.dart';
export 'models/models.dart';

abstract class RemindersApi {
  const RemindersApi();

  Future<PaginateResult<ReminderSummary>> getReminders(
    ListRemindersOptions options,
  );

  Future<Reminder> getReminder(String id);

  Future<Reminder> createReminder(CreateReminder reminder);

  Future<Reminder> updateReminder(String id, UpdateReminder reminder);

  Future<void> deleteReminder(String id);

  Future<List<ReminderEvent>> getRemindersEvents();
}
