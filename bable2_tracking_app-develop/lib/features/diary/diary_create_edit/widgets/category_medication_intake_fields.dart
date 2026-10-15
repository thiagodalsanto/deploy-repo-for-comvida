import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/cubit/diary_create_edit_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class CategoryMedicationIntakeFields extends StatelessWidget {
  const CategoryMedicationIntakeFields({required this.formKey, required this.initialValues, super.key});

  final GlobalKey<FormBuilderState> formKey;
  final DiaryEntryMedicationIntake? initialValues;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void onSaved() {
      final extraFieldDrugName = formKey.currentState?.fields['extra_field_drug_name']?.value
          ?.toString();
      final extraFieldDrugTaken = formKey.currentState?.fields['extra_field_drug_taken']?.value as bool?;

      final extraFields = CreateUpdateDiaryEntryExtraFields.medicationIntake(
        drugName: extraFieldDrugName ?? '',
        drugTaken: extraFieldDrugTaken,
      );

      context.read<DiaryCreateEditCubit>().diaryFields.extraFields = extraFields;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'extra_field_drug_name',
          decoration: InputDecoration(labelText: l10n.diaryExtraFieldDrugNameLabel),
          validator: FormBuilderValidators.required(),
          textInputAction: TextInputAction.next,
          initialValue: initialValues?.drugName,
          onSaved: (_) => onSaved(),
        ),
        const SizedBox(height: 16),
        FormBuilderField<bool>(
          name: 'extra_field_drug_taken',
          initialValue: initialValues?.drugTaken ?? false,
          builder: (field) => Row(
            children: [
              Expanded(child: Text(l10n.diaryExtraFieldDrugTakenLabel)),
              AssistiveUISwitch(
                value: field.value ?? false,
                onChanged: (value) => field.didChange(value),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
