import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/cubit/diary_create_edit_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class CategorySymptomFields extends StatelessWidget {
  const CategorySymptomFields({
    required this.formKey,
    required this.initialValues,
    super.key,
  });

  final GlobalKey<FormBuilderState> formKey;
  final DiaryEntrySymptom? initialValues;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final appLocale = Localizations.localeOf(context);

    void onSaved() {
      final extraFieldSymptom = formKey
          .currentState?.fields['extra_field_symptom']?.value
          ?.toString();
      final extraFieldStartDate = formKey
          .currentState?.fields['extra_field_start_date']?.value as DateTime?;

      final extraFields = CreateUpdateDiaryEntryExtraFields.symptom(
        symptom: extraFieldSymptom ?? '',
        startDate: extraFieldStartDate ?? DateTime.now(),
      );

      context.read<DiaryCreateEditCubit>().diaryFields.extraFields =
          extraFields;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'extra_field_symptom',
          decoration: InputDecoration(
            labelText: l10n.diaryExtraFieldSymptomLabel,
          ),
          validator: FormBuilderValidators.required(),
          textInputAction: TextInputAction.next,
          initialValue: initialValues?.symptom,
          onSaved: (_) => onSaved(),
        ),
        const SizedBox(height: 16),
        FormBuilderDateTimePicker(
          name: 'extra_field_start_date',
          locale: appLocale,
          decoration: InputDecoration(
            labelText: l10n.diaryExtraFieldStartDateLabel,
          ),
          validator: FormBuilderValidators.required(),
          keyboardType: TextInputType.datetime,
          textInputAction: TextInputAction.next,
          initialValue: initialValues?.startDate,
          lastDate: DateTime.now(),
        ),
      ],
    );
  }
}
