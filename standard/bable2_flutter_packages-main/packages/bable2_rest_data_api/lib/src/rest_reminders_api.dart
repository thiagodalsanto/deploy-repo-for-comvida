import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'rest_reminders_api.g.dart';

@RestApi()
abstract class RestRemindersApi extends RemindersApi {
  factory RestRemindersApi(Dio dio, {required String baseUrl}) =
      _RestRemindersApi;

  @override
  @GET('/reminders')
  Future<PaginateResult<ReminderSummary>> getReminders(
    @Queries() ListRemindersOptions options,
  );

  @override
  @GET('/reminders/{id}')
  Future<Reminder> getReminder(@Path() String id);

  @override
  @POST('/reminders')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Reminder> createReminder(@Body() CreateReminder reminder);

  @override
  @PUT('/reminders/{id}')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Reminder> updateReminder(
    @Path() String id,
    @Body() UpdateReminder reminder,
  );

  @override
  @DELETE('/reminders/{id}')
  Future<void> deleteReminder(@Path() String id);

  @override
  @GET('/reminders/events')
  Future<List<ReminderEvent>> getRemindersEvents();
}
