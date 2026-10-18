import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/app/widgets/assistive_text_scale.dart';
import 'package:bable2_tracking_app/features/reminders/reminders.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_create_edit/widgets/widgets.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_events/reminders_events.dart';
import 'package:bable2_tracking_app/features/reminders/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class RemindersCreateEditPage extends StatelessWidget {
  const RemindersCreateEditPage({super.key, this.reminderId});

  final String? reminderId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RemindersCreateEditCubit(
        bable2Repository: context.read<Bable2Repository>(),
      )..fetchData(reminderId),
      child: const RemindersCreateEditView(),
    );
  }
}

class RemindersCreateEditView extends StatefulWidget {
  const RemindersCreateEditView({super.key});

  @override
  State<RemindersCreateEditView> createState() =>
      _RemindersCreateEditViewState();
}

class _RemindersCreateEditViewState extends State<RemindersCreateEditView> {
  late bool _autoValidate;
  final _formKey = GlobalKey<FormBuilderState>();

  ReminderCategory? _selectedCategory;
  Weekdays? _weekdays;
  Set<int>? _time;

  @override
  void initState() {
    super.initState();

    _autoValidate = false;
  }

  List<DropdownMenuItem<ReminderCategory>> _buildCategoryItems() {
    final categories = [
      ReminderCategory.doctorAppointment,
      ReminderCategory.feeding,
      ReminderCategory.fatigueState,
      ReminderCategory.bloodPressureMeasurement,
      ReminderCategory.healthQuestionnaire,
      ReminderCategory.medicationIntake,
      ReminderCategory.recoveryProgress,
    ];

    return categories
        .map(
          (category) => DropdownMenuItem(
            value: category,
            child: ReminderCategoryText(category: category),
          ),
        )
        .toList();
  }

  Widget _buildExtraFields(Reminder? initialValues) {
    if (_selectedCategory == ReminderCategory.medicationIntake) {
      return CategoryMedicationIntakeFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          medicationIntake: (value) => value,
          orElse: () => null,
        ),
      );
    } else if (_selectedCategory == ReminderCategory.doctorAppointment) {
      return CategoryDoctorAppointmentFields(
        formKey: _formKey,
        initialValues: initialValues?.extraFields?.maybeMap(
          doctorAppointment: (value) => value,
          orElse: () => null,
        ),
      );
    }

    return const SizedBox.shrink();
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

    void onCategoryChanged(ReminderCategory? category) {
      _formKey.currentState?.fields.forEach((key, value) {
        if (key != 'weekdays' && key != 'time' && key != 'category') {
          value.didChange(null);
        }
      });

      context.read<RemindersCreateEditCubit>().reminderExtraFields = null;

      setState(() => _selectedCategory = category);
    }

    void onWeekdaysSaved(Weekdays? weekdays) {
      _weekdays = weekdays;
    }

    void onTimeSaved(Set<TimeOfDay>? time) {
      _time = time
          ?.map(
            (e) =>
                (DateTime(
                          1970,
                          1,
                          1,
                          e.hour,
                          e.minute,
                        ).toUtc().millisecondsSinceEpoch.abs() /
                        1000)
                    .ceil(),
          )
          .toSet();
    }

    void onSubmit() {
      if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
        setState(() {
          _autoValidate = true;
        });
        return;
      }

      if (_selectedCategory == ReminderCategory.bloodPressureMeasurement) {
        context.read<RemindersCreateEditCubit>().reminderExtraFields =
            const CreateUpdateReminderExtraFields.bloodPressureMeasurement();
      } else if (_selectedCategory == ReminderCategory.fatigueState) {
        context.read<RemindersCreateEditCubit>().reminderExtraFields =
            const CreateUpdateReminderExtraFields.fatigueState();
      } else if (_selectedCategory == ReminderCategory.recoveryProgress) {
        context.read<RemindersCreateEditCubit>().reminderExtraFields =
            const CreateUpdateReminderExtraFields.recoveryProgress();
      } else if (_selectedCategory == ReminderCategory.feeding) {
        context.read<RemindersCreateEditCubit>().reminderExtraFields =
            const CreateUpdateReminderExtraFields.feeding();
      } else if (_selectedCategory == ReminderCategory.healthQuestionnaire) {
        context.read<RemindersCreateEditCubit>().reminderExtraFields =
            const CreateUpdateReminderExtraFields.healthQuestionnaire();
      }

      final weekdays = <ReminderWeekday>{};
      if (_weekdays != null) {
        if (_weekdays!.sunday == true) {
          weekdays.add(ReminderWeekday.sunday);
        }
        if (_weekdays!.monday == true) {
          weekdays.add(ReminderWeekday.monday);
        }
        if (_weekdays!.tuesday == true) {
          weekdays.add(ReminderWeekday.tuesday);
        }
        if (_weekdays!.wednesday == true) {
          weekdays.add(ReminderWeekday.wednesday);
        }
        if (_weekdays!.thursday == true) {
          weekdays.add(ReminderWeekday.thursday);
        }
        if (_weekdays!.friday == true) {
          weekdays.add(ReminderWeekday.friday);
        }
        if (_weekdays!.saturday == true) {
          weekdays.add(ReminderWeekday.saturday);
        }
      }
      context.read<RemindersCreateEditCubit>().weekdays = weekdays;

      context.read<RemindersCreateEditCubit>().time = _time ?? <int>{};

      context.read<RemindersCreateEditCubit>().submitForm();
    }

    return WillPopScope(
      onWillPop: () async {
        context.beamBack();
        return false;
      },
      child: Theme(
        data: currentTheme,
        child: AssistiveTextScale(
          child: Scaffold(
            appBar: AppBar(
              title: GestureDetector(
                onTap: () => Navigator.of(context).maybePop(),
                child: Text(l10n.labelPrevious),
              ),
              centerTitle: false,
              leading: AssistiveUIIconButton(
                icon: Icons.arrow_back,
                onPressed: () => Navigator.of(context).maybePop(),
                iconColor: Theme.of(context).colorScheme.onSurface,
                color: Colors.transparent,
                size: const Size(48, 48),
                iconSize: 24,
                enableHaptic: false,
                showFeedback: false,
              ),
            ),
            floatingActionButton:
                BlocBuilder<RemindersCreateEditCubit, RemindersCreateEditState>(
                  buildWhen: (previous, current) =>
                      previous is RemindersCreateEditSubmitting ||
                      current is RemindersCreateEditSubmitting ||
                      current is RemindersCreateEditReady,
                  builder: (context, state) {
                    if (state is RemindersCreateEditSubmitting) {
                      return FloatingActionButton(
                        onPressed: null,
                        child: CircularProgressIndicator(
                          color: Theme.of(
                            context,
                          ).colorScheme.onPrimaryContainer,
                        ),
                      );
                    }

                    final isNewEntry = context
                        .read<RemindersCreateEditCubit>()
                        .isNewEntry;
                    return AssistiveUIButton(
                      onPressed: onSubmit,
                      label: isNewEntry == true
                          ? l10n.labelAdd
                          : l10n.labelSave,
                      icon: isNewEntry == true ? Icons.add : Icons.save,
                      size: const Size(160, 56),
                      color: Theme.of(context).colorScheme.primaryContainer,
                      fontColor: Theme.of(
                        context,
                      ).colorScheme.onPrimaryContainer,
                      elevation: 1,
                    );
                  },
                ),
            body: SafeArea(
              child:
                  BlocConsumer<
                    RemindersCreateEditCubit,
                    RemindersCreateEditState
                  >(
                    listener: (context, state) {
                      if (state is RemindersCreateEditReady) {
                        _selectedCategory = state.reminder?.category;
                      }

                      if (state is RemindersCreateEditError) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(l10n.errorUnknown),
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.error,
                            ),
                          );
                      }

                      if (state is RemindersCreateEditSuccess) {
                        context.read<RemindersEventsCalendarBloc>().add(
                          RemindersEventsCalendarSyncEvent(l10n: l10n),
                        );

                        if (state.isNewEntry == false) {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(l10n.remindersEditSuccessMessage),
                                backgroundColor: Colors.green[300],
                              ),
                            );

                          // Refresh the details
                          if (state.reminder != null) {
                            context.read<RemindersDetailsCubit>().fetchData(
                              state.reminder!.id,
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(
                                  l10n.remindersCreateSuccessMessage,
                                ),
                                backgroundColor: Colors.green[300],
                              ),
                            );
                        }

                        // Refresh the reminders list
                        context.read<RemindersListBloc>()
                          ..clearFilters()
                          ..add(RemindersListFetchEvent());

                        Navigator.of(context).maybePop();
                      }
                    },
                    buildWhen: (previous, current) =>
                        current is RemindersCreateEditLoading ||
                        current is RemindersCreateEditReady,
                    builder: (context, state) {
                      if (state is RemindersCreateEditReady) {
                        final initialValues = state.reminder;

                        _weekdays = Weekdays(
                          monday:
                              initialValues?.weekdays.contains(
                                ReminderWeekday.monday,
                              ) ??
                              false,
                          tuesday:
                              initialValues?.weekdays.contains(
                                ReminderWeekday.tuesday,
                              ) ??
                              false,
                          wednesday:
                              initialValues?.weekdays.contains(
                                ReminderWeekday.wednesday,
                              ) ??
                              false,
                          thursday:
                              initialValues?.weekdays.contains(
                                ReminderWeekday.thursday,
                              ) ??
                              false,
                          friday:
                              initialValues?.weekdays.contains(
                                ReminderWeekday.friday,
                              ) ??
                              false,
                          saturday:
                              initialValues?.weekdays.contains(
                                ReminderWeekday.saturday,
                              ) ??
                              false,
                          sunday:
                              initialValues?.weekdays.contains(
                                ReminderWeekday.sunday,
                              ) ??
                              false,
                        );

                        return Column(
                          children: [
                            HeaderText(
                              title: state.isNewEntry == true
                                  ? l10n.remindersNewLabel
                                  : l10n.remindersEditLabel,
                            ),
                            Expanded(
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.only(
                                  top: 8,
                                  bottom: 88,
                                  left: 16,
                                  right: 16,
                                ),
                                child: FormBuilder(
                                  key: _formKey,
                                  autovalidateMode: _autoValidate
                                      ? AutovalidateMode.always
                                      : AutovalidateMode.disabled,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      if (state.isNewEntry == true) ...[
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                          ),
                                          child: Text(
                                            l10n.remindersCreateHeader,
                                            textAlign: TextAlign.center,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.headlineMedium,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                      ],
                                      FormWeekdaysField(
                                        name: 'weekdays',
                                        labelText:
                                            l10n.remindersFieldWeekdaysLabel,
                                        initialValue: _weekdays,
                                        onSaved: onWeekdaysSaved,
                                      ),
                                      const SizedBox(height: 16),
                                      FormMultipleTimeField(
                                        name: 'time',
                                        labelText: l10n.remindersFieldTimeLabel,
                                        addTimeLabel: l10n.labelAdd,
                                        initialValue: initialValues?.time
                                            .map(
                                              (e) => TimeOfDay.fromDateTime(
                                                DateTime.fromMillisecondsSinceEpoch(
                                                  e * 1000,
                                                  isUtc: true,
                                                ).toLocal(),
                                              ),
                                            )
                                            .toSet(),
                                        onSaved: onTimeSaved,
                                      ),
                                      const SizedBox(height: 16),
                                      FormBuilderDropdown<ReminderCategory>(
                                        name: 'category',
                                        items: _buildCategoryItems(),
                                        decoration: InputDecoration(
                                          labelText:
                                              l10n.remindersFieldCategoryLabel,
                                        ),
                                        validator:
                                            FormBuilderValidators.required(),
                                        initialValue: initialValues?.category,
                                        onChanged: onCategoryChanged,
                                      ),
                                      _buildExtraFields(initialValues),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }

                      return const Center(child: CircularProgressIndicator());
                    },
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
