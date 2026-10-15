import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/cubit/diary_create_edit_cubit.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_health_questionnaire_options_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class CategoryHealthQuestionnaireFields extends StatelessWidget {
  const CategoryHealthQuestionnaireFields({
    required this.formKey,
    required this.initialValues,
    super.key,
  });

  final GlobalKey<FormBuilderState> formKey;
  final DiaryEntryHealthQuestionnaire? initialValues;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    void onSaved() {
      final extraFieldQuestionOne = formKey
              .currentState
              ?.fields['extra_field_question_one']
              ?.value as DiaryEntryHealthQuestionnaireOptions? ??
          DiaryEntryHealthQuestionnaireOptions.notAtAll;
      final extraFieldQuestionTwo = formKey
              .currentState
              ?.fields['extra_field_question_two']
              ?.value as DiaryEntryHealthQuestionnaireOptions? ??
          DiaryEntryHealthQuestionnaireOptions.notAtAll;
      final extraFieldQuestionThree = formKey
              .currentState
              ?.fields['extra_field_question_three']
              ?.value as DiaryEntryHealthQuestionnaireOptions? ??
          DiaryEntryHealthQuestionnaireOptions.notAtAll;
      final extraFieldQuestionFour = formKey
              .currentState
              ?.fields['extra_field_question_four']
              ?.value as DiaryEntryHealthQuestionnaireOptions? ??
          DiaryEntryHealthQuestionnaireOptions.notAtAll;
      final extraFieldQuestionFive = formKey
              .currentState
              ?.fields['extra_field_question_five']
              ?.value as DiaryEntryHealthQuestionnaireOptions? ??
          DiaryEntryHealthQuestionnaireOptions.notAtAll;
      final extraFieldQuestionSix = formKey
              .currentState
              ?.fields['extra_field_question_six']
              ?.value as DiaryEntryHealthQuestionnaireOptions? ??
          DiaryEntryHealthQuestionnaireOptions.notAtAll;
      final extraFieldQuestionSeven = formKey
              .currentState
              ?.fields['extra_field_question_seven']
              ?.value as DiaryEntryHealthQuestionnaireOptions? ??
          DiaryEntryHealthQuestionnaireOptions.notAtAll;
      final extraFieldQuestionEight = formKey
              .currentState
              ?.fields['extra_field_question_eight']
              ?.value as DiaryEntryHealthQuestionnaireOptions? ??
          DiaryEntryHealthQuestionnaireOptions.notAtAll;
      final extraFieldQuestionNine = formKey
              .currentState
              ?.fields['extra_field_question_nine']
              ?.value as DiaryEntryHealthQuestionnaireOptions? ??
          DiaryEntryHealthQuestionnaireOptions.notAtAll;

      final extraFields = CreateUpdateDiaryEntryExtraFields.healthQuestionnaire(
        questionOne: extraFieldQuestionOne,
        questionTwo: extraFieldQuestionTwo,
        questionThree: extraFieldQuestionThree,
        questionFour: extraFieldQuestionFour,
        questionFive: extraFieldQuestionFive,
        questionSix: extraFieldQuestionSix,
        questionSeven: extraFieldQuestionSeven,
        questionEight: extraFieldQuestionEight,
        questionNine: extraFieldQuestionNine,
      );

      context.read<DiaryCreateEditCubit>().diaryFields.extraFields =
          extraFields;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        Text(
          l10n.diaryExtraFieldHealthQuestionnaireHint,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        FormSelectableListField<DiaryEntryHealthQuestionnaireOptions>(
          name: 'extra_field_question_one',
          labelText: l10n.labelProblemNumber(1),
          fieldText: l10n.diaryHealthQuestionnaireQuestionOne,
          selectableText: l10n.labelOptions,
          initialValue: initialValues?.questionOne,
          validator: FormBuilderValidators.required(),
          items: DiaryEntryHealthQuestionnaireOptions.values,
          itemBuilder: (context, item) =>
              DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: item,
            style: theme.textTheme.bodyMedium,
          ),
          onSaved: (_) => onSaved(),
        ),
        const SizedBox(height: 16),
        FormSelectableListField<DiaryEntryHealthQuestionnaireOptions>(
          name: 'extra_field_question_two',
          labelText: l10n.labelProblemNumber(2),
          fieldText: l10n.diaryHealthQuestionnaireQuestionTwo,
          selectableText: l10n.labelOptions,
          initialValue: initialValues?.questionTwo,
          validator: FormBuilderValidators.required(),
          items: DiaryEntryHealthQuestionnaireOptions.values,
          itemBuilder: (context, item) =>
              DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: item,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 16),
        FormSelectableListField<DiaryEntryHealthQuestionnaireOptions>(
          name: 'extra_field_question_three',
          labelText: l10n.labelProblemNumber(3),
          fieldText: l10n.diaryHealthQuestionnaireQuestionThree,
          selectableText: l10n.labelOptions,
          initialValue: initialValues?.questionThree,
          validator: FormBuilderValidators.required(),
          items: DiaryEntryHealthQuestionnaireOptions.values,
          itemBuilder: (context, item) =>
              DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: item,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 16),
        FormSelectableListField<DiaryEntryHealthQuestionnaireOptions>(
          name: 'extra_field_question_four',
          labelText: l10n.labelProblemNumber(4),
          fieldText: l10n.diaryHealthQuestionnaireQuestionFour,
          selectableText: l10n.labelOptions,
          initialValue: initialValues?.questionFour,
          validator: FormBuilderValidators.required(),
          items: DiaryEntryHealthQuestionnaireOptions.values,
          itemBuilder: (context, item) =>
              DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: item,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 16),
        FormSelectableListField<DiaryEntryHealthQuestionnaireOptions>(
          name: 'extra_field_question_five',
          labelText: l10n.labelProblemNumber(5),
          fieldText: l10n.diaryHealthQuestionnaireQuestionFive,
          selectableText: l10n.labelOptions,
          initialValue: initialValues?.questionFive,
          validator: FormBuilderValidators.required(),
          items: DiaryEntryHealthQuestionnaireOptions.values,
          itemBuilder: (context, item) =>
              DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: item,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 16),
        FormSelectableListField<DiaryEntryHealthQuestionnaireOptions>(
          name: 'extra_field_question_six',
          labelText: l10n.labelProblemNumber(6),
          fieldText: l10n.diaryHealthQuestionnaireQuestionSix,
          selectableText: l10n.labelOptions,
          initialValue: initialValues?.questionSix,
          validator: FormBuilderValidators.required(),
          items: DiaryEntryHealthQuestionnaireOptions.values,
          itemBuilder: (context, item) =>
              DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: item,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 16),
        FormSelectableListField<DiaryEntryHealthQuestionnaireOptions>(
          name: 'extra_field_question_seven',
          labelText: l10n.labelProblemNumber(7),
          fieldText: l10n.diaryHealthQuestionnaireQuestionSeven,
          selectableText: l10n.labelOptions,
          initialValue: initialValues?.questionSeven,
          validator: FormBuilderValidators.required(),
          items: DiaryEntryHealthQuestionnaireOptions.values,
          itemBuilder: (context, item) =>
              DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: item,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 16),
        FormSelectableListField<DiaryEntryHealthQuestionnaireOptions>(
          name: 'extra_field_question_eight',
          labelText: l10n.labelProblemNumber(8),
          fieldText: l10n.diaryHealthQuestionnaireQuestionEight,
          selectableText: l10n.labelOptions,
          initialValue: initialValues?.questionEight,
          validator: FormBuilderValidators.required(),
          items: DiaryEntryHealthQuestionnaireOptions.values,
          itemBuilder: (context, item) =>
              DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: item,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 16),
        FormSelectableListField<DiaryEntryHealthQuestionnaireOptions>(
          name: 'extra_field_question_nine',
          labelText: l10n.labelProblemNumber(9),
          fieldText: l10n.diaryHealthQuestionnaireQuestionNine,
          selectableText: l10n.labelOptions,
          initialValue: initialValues?.questionNine,
          validator: FormBuilderValidators.required(),
          items: DiaryEntryHealthQuestionnaireOptions.values,
          itemBuilder: (context, item) =>
              DiaryEntryHealthQuestionnaireOptionsText(
            healthQuestionnaireOptions: item,
            style: theme.textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
