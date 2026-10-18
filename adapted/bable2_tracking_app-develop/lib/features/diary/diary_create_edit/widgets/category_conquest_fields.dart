import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/cubit/diary_create_edit_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class CategoryConquestFields extends StatelessWidget {
  const CategoryConquestFields({
    required this.formKey,
    required this.initialValues,
    super.key,
  });

  final GlobalKey<FormBuilderState> formKey;
  final DiaryEntryConquest? initialValues;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void onSaved() {
      final extraFieldConquest = formKey
          .currentState?.fields['extra_field_conquest']?.value
          ?.toString();

      final extraFields = CreateUpdateDiaryEntryExtraFields.conquest(
        conquest: extraFieldConquest ?? '',
      );

      context.read<DiaryCreateEditCubit>().diaryFields.extraFields =
          extraFields;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        FormBuilderTextField(
          name: 'extra_field_conquest',
          decoration: InputDecoration(
            labelText: l10n.diaryExtraFieldConquestLabel,
          ),
          validator: FormBuilderValidators.required(),
          textInputAction: TextInputAction.next,
          initialValue: initialValues?.conquest,
          onSaved: (_) => onSaved(),
        ),
      ],
    );
  }
}
