import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_list/reminders_list.dart';
import 'package:bable2_tracking_app/features/reminders/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class RemindersListFiltersDialog extends StatefulWidget {
  const RemindersListFiltersDialog({super.key});

  @override
  State<RemindersListFiltersDialog> createState() => _RemindersListFiltersDialogState();
}

class _RemindersListFiltersDialogState extends State<RemindersListFiltersDialog> {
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

      context.read<RemindersListBloc>().filters.category = _filterFields.category;

      context.read<RemindersListBloc>().add(RemindersListFetchEvent());

      Navigator.of(context).maybePop();
    }

    void onCancel() {
      Navigator.of(context).maybePop();
    }

    return AlertDialog(
  title: Text(l10n.listFilters),
  content: FormBuilder(
        key: _formKey,
        autovalidateMode: _autoValidate ? AutovalidateMode.always : AutovalidateMode.disabled,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FormBuilderDropdown<ReminderCategory>(
              name: 'category',
              items: _buildCategoryItems(),
              decoration: InputDecoration(
                labelText: l10n.remindersFieldCategoryLabel,
                suffixIcon:
                    (_formKey.currentState == null && _filterFields.category != null) ||
                        _formKey.currentState?.fields['category']?.value != null
                    ? IconButton(icon: Icon(Icons.clear, color: Theme.of(context).colorScheme.onSurface, size: 20), onPressed: () => _formKey.currentState?.fields['category']?.didChange(null))
                    : null,
              ),
              initialValue: _filterFields.category,
              autofocus: true,
              onChanged: (_) => setState(() {}),
              onSaved: (newValue) => _filterFields.category = newValue,
            ),
          ],
        ),
      ),
  actions: <Widget> [
  TextButton(onPressed: onClean, child: Text(l10n.labelClean)),
  TextButton(onPressed: onCancel, child: Text(l10n.labelCancel)),
  TextButton(onPressed: onSubmit, child: Text(l10n.labelApply)),
],
);
  }
}
