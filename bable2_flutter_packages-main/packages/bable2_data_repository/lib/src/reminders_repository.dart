import 'package:bable2_data_api/bable2_data_api.dart';

class RemindersRepository {
  const RemindersRepository({
    required RemindersApi remindersApi,
  }) : _remindersApi = remindersApi;

  final RemindersApi _remindersApi;

  Future<PaginateResult<ReminderSummary>> getReminders(
    ListRemindersOptions options,
  ) =>
      _remindersApi.getReminders(options);

  Future<Reminder> getReminder(String id) => _remindersApi.getReminder(id);

  Future<Reminder> createReminder(CreateReminder reminder) =>
      _remindersApi.createReminder(reminder);

  Future<Reminder> updateReminder(String id, UpdateReminder reminder) =>
      _remindersApi.updateReminder(id, reminder);

  Future<void> deleteReminder(String id) => _remindersApi.deleteReminder(id);

  Future<List<ReminderEvent>> getRemindersEvents() =>
      _remindersApi.getRemindersEvents();
}
