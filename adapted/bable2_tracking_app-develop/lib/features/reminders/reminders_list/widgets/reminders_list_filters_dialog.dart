import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/app/widgets/dropdown_no_highlight_theme.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_list/reminders_list.dart';
import 'package:bable2_tracking_app/features/reminders/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class RemindersListFiltersDialog extends StatefulWidget {
  const RemindersListFiltersDialog({super.key});

  @override
  State<RemindersListFiltersDialog> createState() =>
      _RemindersListFiltersDialogState();
}

class _RemindersListFiltersDialogState
    extends State<RemindersListFiltersDialog> {
  late bool _autoValidate;
  final _formKey = GlobalKey<FormBuilderState>();

  late final RemindersListFilterFields _filterFields;

  @override
  void initState() {
    super.initState();

    _autoValidate = false;
    _filterFields = context.read<RemindersListBloc>().filters;
  }

  List<DropdownMenuItem<ReminderCategory>> _buildCategoryItems() {
    return ReminderCategory.values
        .map(
          (category) => DropdownMenuItem(
            value: category,
            child: ReminderCategoryText(category: category),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void onClean() {
      context.read<RemindersListBloc>().clearFilters();
      context.read<RemindersListBloc>().add(RemindersListFetchEvent());

      Navigator.of(context).maybePop();
    }

    void onSubmit() {
      if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
        setState(() {
          _autoValidate = true;
        });
        return;
      }

      context.read<RemindersListBloc>().filters.category =
          _filterFields.category;

      context.read<RemindersListBloc>().add(RemindersListFetchEvent());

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
              child: FormBuilderDropdown<ReminderCategory>(
                name: 'category',
                items: _buildCategoryItems(),
                decoration: InputDecoration(
                  labelText: l10n.remindersFieldCategoryLabel,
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
