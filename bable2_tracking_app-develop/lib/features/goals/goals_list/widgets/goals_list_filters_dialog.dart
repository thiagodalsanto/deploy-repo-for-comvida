import 'package:bable2_tracking_app/features/goals/goals_list/bloc/goals_list_bloc.dart';
import 'package:bable2_tracking_app/features/goals/goals_list/models/goals_list_filter_fields.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class GoalsListFiltersDialog extends StatefulWidget {
  const GoalsListFiltersDialog({super.key});

  @override
  State<GoalsListFiltersDialog> createState() => _GoalsListFiltersDialogState();
}

class _GoalsListFiltersDialogState extends State<GoalsListFiltersDialog> {
  late bool _autoValidate;
  final _formKey = GlobalKey<FormBuilderState>();

  late final GoalsListFilterFields _filterFields;

  @override
  void initState() {
    super.initState();

    _autoValidate = false;
    _filterFields = context.read<GoalsListBloc>().filters;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final appLocale = Localizations.localeOf(context);

    void onClean() {
      context.read<GoalsListBloc>().clearFilters();
      context.read<GoalsListBloc>().add(GoalsListFetchEvent());

      Navigator.of(context).maybePop();
    }

    void onSubmit() {
      if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
        setState(() {
          _autoValidate = true;
        });
        return;
      }

      context.read<GoalsListBloc>().filters.onlyAchieved =
          _filterFields.onlyAchieved;
      context.read<GoalsListBloc>().filters.interval = _filterFields.interval;
      context.read<GoalsListBloc>().filters.startDate = _filterFields.startDate;
      context.read<GoalsListBloc>().filters.endDate = _filterFields.endDate;

      context.read<GoalsListBloc>().add(GoalsListFetchEvent());

      Navigator.of(context).maybePop();
    }

    void onCancel() {
      Navigator.of(context).maybePop();
    }

    return AssistiveUIAlertDialog(
      title: l10n.listFilters,
      width: 480,
      padding: 20,
      borderRadius: 24,
      backgroundColor: Theme.of(context).colorScheme.surface,
      titleColor: Theme.of(context).colorScheme.onSurface,
      contentColor: Theme.of(context).colorScheme.onSurfaceVariant,
      actionsAlignment: WrapAlignment.spaceBetween,
      contentWidget: FormBuilder(
        key: _formKey,
        autovalidateMode:
            _autoValidate ? AutovalidateMode.always : AutovalidateMode.disabled,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FormBuilderField<bool>(
              name: 'only_achieved',
              initialValue: _filterFields.onlyAchieved ?? false,
              onSaved: (value) => _filterFields.onlyAchieved = value,
              builder: (field) => Row(
                children: [
                  Expanded(child: Text(l10n.goalsShowOnlyAchieved)),
                  AssistiveUISwitch(
                    value: field.value ?? false,
                    onChanged: (value) => field.didChange(value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            FormDateTimeIntervalField(
              formKey: _formKey,
              fieldName: 'interval',
              locale: appLocale,
              intervalFieldLabelText: l10n.listFilterInterval,
              startDateFieldLabelText: l10n.listFilterStartDate,
              endDateFieldLabelText: l10n.listFilterEndDate,
              intervalFieldInitialValue: _filterFields.interval,
              startDateFieldInitialValue: _filterFields.startDate,
              endDateFieldInitialValue: _filterFields.endDate,
              onSaved: (interval, startDate, endDate) {
                _filterFields
                  ..interval = interval
                  ..startDate = startDate
                  ..endDate = endDate;
              },
              intervalString: DateTimeIntervalString(
                today: l10n.datetimeIntervalToday,
                yesterday: l10n.datetimeIntervalYesterday,
                lastWeek: l10n.datetimeIntervalLastWeek,
                lastMonth: l10n.datetimeIntervalLastMonth,
                custom: l10n.datetimeIntervalCustom,
                errorStartDateAfterEndDate: l10n.errorStartDateAfterEndDate,
              ),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        AssistiveUITextButton(
          onPressed: onClean,
          label: l10n.labelClean,
          fontColor: Theme.of(context).colorScheme.error,
          size: const Size(84, 48),
          touchPadding: 4,
        ),
        AssistiveUITextButton(
          onPressed: onCancel,
          label: l10n.labelCancel,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          fontColor: Theme.of(context).colorScheme.onSurfaceVariant,
          size: const Size(84, 48),
          touchPadding: 4,
        ),
        AssistiveUITextButton(
          onPressed: onSubmit,
          label: l10n.labelApply,
          color: Theme.of(context).colorScheme.primary,
          fontColor: Theme.of(context).colorScheme.onPrimary,
          size: const Size(84, 48),
          touchPadding: 4,
        ),
      ],
    );
  }
}
