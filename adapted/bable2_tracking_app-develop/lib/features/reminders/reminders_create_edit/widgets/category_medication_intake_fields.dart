import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_create_edit/cubit/reminders_create_edit_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class CategoryMedicationIntakeFields extends StatelessWidget {
  const CategoryMedicationIntakeFields({
    required this.formKey,
    required this.initialValues,
    super.key,
  });

  final GlobalKey<FormBuilderState> formKey;
  final ReminderMedicationIntake? initialValues;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void onSaved() {
      final extraFieldDrugName = formKey
          .currentState?.fields['extra_field_drug_name']?.value
          ?.toString();
      final extraFieldNotes =
          formKey.currentState?.fields['extra_field_notes']?.value?.toString();

      final extraFields = CreateUpdateReminderExtraFields.medicationIntake(
        drugName: extraFieldDrugName ?? '',
        notes: extraFieldNotes,
      );

      context.read<RemindersCreateEditCubit>().reminderExtraFields =
          extraFields;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'extra_field_drug_name',
          decoration: InputDecoration(
            labelText: l10n.remindersExtraFieldDrugNameLabel,
          ),
          validator: FormBuilderValidators.required(),
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          initialValue: initialValues?.drugName,
          onSaved: (_) => onSaved(),
        ),
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'extra_field_notes',
          decoration: InputDecoration(
            labelText: l10n.remindersExtraFieldNotesLabel,
          ),
          minLines: 3,
          maxLines: null,
          keyboardType: TextInputType.multiline,
          initialValue: initialValues?.notes,
        ),
      ],
    );
  }
}
