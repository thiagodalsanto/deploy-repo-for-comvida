import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_details/cubit/reminders_actions_cubit.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_details/cubit/reminders_details_cubit.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_details/widgets/widgets.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_events/reminders_events.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_list/reminders_list.dart';
import 'package:bable2_tracking_app/features/reminders/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class RemindersDetailsPage extends StatelessWidget {
  const RemindersDetailsPage({required this.reminderId, super.key});

  final String reminderId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<RemindersDetailsCubit>(context)..fetchData(reminderId),
        ),
        BlocProvider(
          create: (context) => RemindersActionsCubit(bable2Repository: context.read<Bable2Repository>()),
        ),
      ],
      child: RemindersDetailsView(reminderId: reminderId),
    );
  }
}

class RemindersDetailsView extends StatefulWidget {
  const RemindersDetailsView({required this.reminderId, super.key});

  final String reminderId;

  @override
  State<RemindersDetailsView> createState() => _RemindersDetailsViewState();
}

class _RemindersDetailsViewState extends State<RemindersDetailsView> {
  Widget _buildExtraFields(ReminderCategory category, ReminderExtraFields? extraFields) {
    return extraFields?.maybeMap(
          medicationIntake: (value) => CategoryMedicationFields(extraFields: value),
          doctorAppointment: (value) => CategoryDoctorFields(extraFields: value),
          orElse: () => const SizedBox.shrink(),
        ) ??
        const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentTheme = UILightTheme.reminders;

    // TODO Reimplement Dark theme
    // final currentTheme =
    //     MediaQuery.of(context).platformBrightness == Brightness.light
    //         ? UILightTheme.reminders
    //         : UIDarkTheme.reminders;

    void onEditTap() {
      context.beamToNamed(RouterRoutes.remindersEdit(widget.reminderId));
    }

    void onDeleteTap() {
      showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(l10n.remindersDelete),
          content: Text(l10n.remindersDeleteConfirm),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).maybePop();
              },
              child: Text(l10n.labelCancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).maybePop();
                context.read<RemindersActionsCubit>().deleteEntry(widget.reminderId);
              },
              child: Text(l10n.labelDelete),
            ),
          ],
        ),
      );
    }

    return WillPopScope(
      onWillPop: () async {
        context.beamBack();
        return false;
      },
      child: Theme(
        data: currentTheme,
        child: Scaffold(
          appBar: AppBar(
            title: GestureDetector(
              onTap: () => Navigator.of(context).maybePop(),
              child: Text(l10n.labelPrevious),
            ),
            centerTitle: false,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.onSurface, size: 24),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
          floatingActionButton: SpeedDial(
            icon: Icons.more_vert,
            activeIcon: Icons.close,
            tooltip: l10n.labelActions,
            children: [
              SpeedDialChild(child: Icon(Icons.delete), label: l10n.labelDelete, onTap: onDeleteTap),
              SpeedDialChild(child: Icon(Icons.edit), label: l10n.labelEdit, onTap: onEditTap),
            ],
          ),
          body: BlocListener<RemindersActionsCubit, RemindersActionsState>(
            listener: (context, state) {
              if (state is RemindersActionsError) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(l10n.errorUnknown),
                      backgroundColor: Theme.of(context).colorScheme.error,
                    ),
                  );
              }

              if (state is RemindersActionsDeleteSuccess) {
                context.read<RemindersEventsCalendarBloc>().add(
                  RemindersEventsCalendarSyncEvent(l10n: l10n),
                );

                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(l10n.remindersDeleteSuccessMessage),
                      backgroundColor: Colors.green[300],
                    ),
                  );

                // Refresh the reminders list
                context.read<RemindersListBloc>().add(RemindersListFetchEvent());

                Navigator.of(context).maybePop();
              }
            },
            child: SafeArea(
              child: Column(
                children: [
                  HeaderText(title: l10n.labelDetails),
                  BlocConsumer<RemindersDetailsCubit, RemindersDetailsState>(
                    listener: (context, state) {
                      if (state is RemindersDetailsError) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(l10n.errorUnknown),
                              backgroundColor: Theme.of(context).colorScheme.error,
                            ),
                          );

                        Navigator.of(context).maybePop();
                      }
                    },
                    builder: (context, state) {
                      if (state is RemindersDetailsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is RemindersDetailsLoaded) {
                        final reminder = state.data!;

                        final weekdays = Weekdays(
                          monday: reminder.weekdays.contains(ReminderWeekday.monday),
                          tuesday: reminder.weekdays.contains(ReminderWeekday.tuesday),
                          wednesday: reminder.weekdays.contains(ReminderWeekday.wednesday),
                          thursday: reminder.weekdays.contains(ReminderWeekday.thursday),
                          friday: reminder.weekdays.contains(ReminderWeekday.friday),
                          saturday: reminder.weekdays.contains(ReminderWeekday.saturday),
                          sunday: reminder.weekdays.contains(ReminderWeekday.sunday),
                        );

                        final time = reminder.time.toList()..sort((a, b) => a.compareTo(b));

                        return Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.only(bottom: 88, left: 16, right: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                DetailsField(
                                  title: l10n.remindersFieldCategoryLabel,
                                  child: ReminderCategoryText(
                                    category: reminder.category,
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsWeekdaysField(
                                  title: l10n.remindersFieldWeekdaysLabel,
                                  value: weekdays,
                                ),
                                DetailsField(
                                  title: l10n.remindersFieldTimeLabel,
                                  child: Text(
                                    time
                                        .map(
                                          (e) => DateFormat.Hm().format(
                                            DateTime.fromMillisecondsSinceEpoch(
                                              e * 1000,
                                              isUtc: true,
                                            ).toLocal(),
                                          ),
                                        )
                                        .join('; '),
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsField(
                                  title: l10n.fieldCreatedAtLabel,
                                  child: DateFormatText(
                                    dateTime: reminder.createdAt,
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsField(
                                  title: l10n.fieldUpdatedAtLabel,
                                  child: reminder.updatedAt == null
                                      ? const Text('')
                                      : DateFormatText(
                                          dateTime: reminder.updatedAt,
                                          style: Theme.of(context).textTheme.titleMedium,
                                        ),
                                ),
                                _buildExtraFields(reminder.category, reminder.extraFields),
                              ],
                            ),
                          ),
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
