import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/app/widgets/dropdown_no_highlight_theme.dart';
import 'package:bable2_tracking_app/features/diary/diary.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_category_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class DiaryListFiltersDialog extends StatefulWidget {
  const DiaryListFiltersDialog({super.key});

  @override
  State<DiaryListFiltersDialog> createState() => _DiaryListFiltersDialogState();
}

class _DiaryListFiltersDialogState extends State<DiaryListFiltersDialog> {
  late bool _autoValidate;
  final _formKey = GlobalKey<FormBuilderState>();

  late final DiaryListFilterFields _filterFields;

  @override
  void initState() {
    super.initState();

    _autoValidate = false;
    _filterFields = context.read<DiaryListBloc>().filters;
  }

  List<DropdownMenuItem<DiaryEntryCategory>> _buildCategoryItems() {
    return DiaryEntryCategory.values
        .map(
          (category) => DropdownMenuItem(
            value: category,
            child: DiaryEntryCategoryText(category: category),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final appLocale = Localizations.localeOf(context);

    void onClean() {
      context.read<DiaryListBloc>().clearFilters();
      context.read<DiaryListBloc>().add(DiaryListFetchEvent());

      Navigator.of(context).maybePop();
    }

    void onSubmit() {
      if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
        setState(() {
          _autoValidate = true;
        });
        return;
      }

      context.read<DiaryListBloc>().filters.category = _filterFields.category;
      context.read<DiaryListBloc>().filters.interval = _filterFields.interval;
      context.read<DiaryListBloc>().filters.startDate = _filterFields.startDate;
      context.read<DiaryListBloc>().filters.endDate = _filterFields.endDate;

      context.read<DiaryListBloc>().add(DiaryListFetchEvent());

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
        autovalidateMode: _autoValidate
            ? AutovalidateMode.always
            : AutovalidateMode.disabled,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownNoHighlightTheme(
              child: FormBuilderDropdown<DiaryEntryCategory>(
                name: 'category',
                items: _buildCategoryItems(),
                decoration: InputDecoration(
                  labelText: l10n.diaryFieldCategoryLabel,
                  suffixIcon:
                      (_formKey.currentState == null &&
                              _filterFields.category != null) ||
                          _formKey.currentState?.fields['category']?.value !=
                              null
                      ? AssistiveUIIconButton(
                          onPressed: () => _formKey
                              .currentState
                              ?.fields['category']
                              ?.didChange(null),
                          icon: Icons.clear,
                          iconColor: Theme.of(context).colorScheme.onSurface,
                          color: Colors.transparent,
                          size: const Size(40, 40),
                          iconSize: 20,
                        )
                      : null,
                ),
                initialValue: _filterFields.category,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                onSaved: (newValue) => _filterFields.category = newValue,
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
