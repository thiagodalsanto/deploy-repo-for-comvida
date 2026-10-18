import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/cubit/diary_create_edit_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class CategoryRecoveryProgressFields extends StatelessWidget {
  const CategoryRecoveryProgressFields({
    required this.formKey,
    required this.initialValues,
    super.key,
  });

  final GlobalKey<FormBuilderState> formKey;
  final DiaryEntryRecoveryProgress? initialValues;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void onSaved() {
      final extraFieldProgress = formKey
          .currentState?.fields['extra_field_progress']?.value
          ?.toString();

      final extraFields = CreateUpdateDiaryEntryExtraFields.recoveryProgress(
        progress: extraFieldProgress ?? '',
      );

      context.read<DiaryCreateEditCubit>().diaryFields.extraFields =
          extraFields;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'extra_field_progress',
          decoration: InputDecoration(
            labelText: l10n.diaryExtraFieldProgressLabel,
          ),
          validator: FormBuilderValidators.required(),
          textInputAction: TextInputAction.next,
          initialValue: initialValues?.progress,
          onSaved: (_) => onSaved(),
        ),
      ],
    );
  }
}
