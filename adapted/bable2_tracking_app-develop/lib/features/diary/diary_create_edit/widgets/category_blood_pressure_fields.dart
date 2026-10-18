import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/cubit/diary_create_edit_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class CategoryBloodPressureFields extends StatelessWidget {
  const CategoryBloodPressureFields({
    required this.formKey,
    required this.initialValues,
    super.key,
  });

  final GlobalKey<FormBuilderState> formKey;
  final DiaryEntryBloodPressure? initialValues;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void onSaved() {
      final extraFieldSystolicBloodPressure = formKey
          .currentState?.fields['extra_field_systolic_blood_pressure']?.value
          ?.toString();
      final extraFieldDiastolicBloodPressure = formKey
          .currentState?.fields['extra_field_diastolic_blood_pressure']?.value
          ?.toString();

      final extraFields =
          CreateUpdateDiaryEntryExtraFields.bloodPressureMeasurement(
        systolicBloodPressureValue:
            double.tryParse(extraFieldSystolicBloodPressure ?? '') ?? 0,
        diastolicBloodPressureValue:
            double.tryParse(extraFieldDiastolicBloodPressure ?? '') ?? 0,
      );

      context.read<DiaryCreateEditCubit>().diaryFields.extraFields =
          extraFields;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'extra_field_systolic_blood_pressure',
          decoration: InputDecoration(
            labelText: l10n.diaryExtraFieldSystolicBloodPressureLabel,
          ),
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
            FormBuilderValidators.numeric(),
          ]),
          keyboardType: const TextInputType.numberWithOptions(
            signed: true,
            decimal: true,
          ),
          textInputAction: TextInputAction.next,
          initialValue: initialValues?.systolicBloodPressureValue.toString(),
          onSaved: (_) => onSaved(),
        ),
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'extra_field_diastolic_blood_pressure',
          decoration: InputDecoration(
            labelText: l10n.diaryExtraFieldDiastolicBloodPressureLabel,
          ),
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
            FormBuilderValidators.numeric(),
          ]),
          keyboardType: const TextInputType.numberWithOptions(
            signed: true,
            decimal: true,
          ),
          textInputAction: TextInputAction.next,
          initialValue: initialValues?.diastolicBloodPressureValue.toString(),
        ),
      ],
    );
  }
}
