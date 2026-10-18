import 'package:bable2_tracking_app/features/goals/goals_steps_details/goals_steps_details.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class GoalsStepsCreateDiaryEntryDialog extends StatefulWidget {
  const GoalsStepsCreateDiaryEntryDialog({required this.stepId, super.key});

  final String stepId;

  @override
  State<GoalsStepsCreateDiaryEntryDialog> createState() => _GoalsStepsCreateDiaryEntryDialogState();
}

class _GoalsStepsCreateDiaryEntryDialogState extends State<GoalsStepsCreateDiaryEntryDialog> {
  late bool _autoValidate;
  final _formKey = GlobalKey<FormBuilderState>();

  String? _entryNotesField;

  @override
  void initState() {
    super.initState();

    _autoValidate = false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void onSubmit() {
      if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
        setState(() {
          _autoValidate = true;
        });
        return;
      }

      context.read<GoalsStepsActionsCubit>().createDiaryEntry(widget.stepId, _entryNotesField!);

      Navigator.of(context).maybePop();
    }

    void onCancel() {
      Navigator.of(context).maybePop();
    }

    return AssistiveUIAlertDialog(
      title: l10n.goalsStepCreateDiaryEntry,
      backgroundColor: Theme.of(context).colorScheme.surface,
      titleColor: Theme.of(context).colorScheme.onSurface,
      contentColor: Theme.of(context).colorScheme.onSurfaceVariant,
      contentWidget: FormBuilder(
        key: _formKey,
        autovalidateMode: _autoValidate ? AutovalidateMode.always : AutovalidateMode.disabled,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FormBuilderTextField(
              name: 'notes',
              decoration: InputDecoration(labelText: l10n.goalsFieldNotesLabel),
              validator: FormBuilderValidators.required(),
              minLines: 3,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              autofocus: true,
              onSaved: (newValue) => _entryNotesField = newValue,
              onSubmitted: (_) => onSubmit(),
            ),
          ],
        ),
      ),
      actions: [
        AssistiveUITextButton(
          onPressed: onCancel,
          label: l10n.labelCancel,
          fontColor: Colors.blueGrey.shade300,
          size: const Size(100, 48),
        ),
        AssistiveUITextButton(onPressed: onSubmit, label: l10n.labelCreate, size: const Size(100, 48)),
      ],
    );
  }
}
