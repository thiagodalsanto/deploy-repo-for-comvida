import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/app/widgets/dropdown_no_highlight_theme.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/cubit/diary_create_edit_cubit.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_feeding_difficulty_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class CategoryFeedingFields extends StatelessWidget {
  const CategoryFeedingFields({
    required this.formKey,
    required this.initialValues,
    super.key,
  });

  final GlobalKey<FormBuilderState> formKey;
  final DiaryEntryFeeding? initialValues;

  List<DropdownMenuItem<DiaryEntryFeedingDifficulty>> _buildFeedingItems() {
    return DiaryEntryFeedingDifficulty.values
        .map(
          (feedingDifficulty) => DropdownMenuItem(
            value: feedingDifficulty,
            child: DiaryEntryFeedingDifficultyText(
              feedingDifficulty: feedingDifficulty,
            ),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void onSaved() {
      final extraFieldFeedingDifficulty =
          formKey.currentState?.fields['extra_field_feeding_difficulty']?.value
              as DiaryEntryFeedingDifficulty?;

      final extraFields = CreateUpdateDiaryEntryExtraFields.feeding(
        feedingDifficulty:
            extraFieldFeedingDifficulty ?? DiaryEntryFeedingDifficulty.foodType,
      );

      context.read<DiaryCreateEditCubit>().diaryFields.extraFields =
          extraFields;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        DropdownNoHighlightTheme(
          child: FormBuilderDropdown<DiaryEntryFeedingDifficulty>(
            name: 'extra_field_feeding_difficulty',
            items: _buildFeedingItems(),
            decoration: InputDecoration(
              labelText: l10n.diaryExtraFieldFeedingDifficultyLabel,
            ),
            validator: FormBuilderValidators.required(),
            initialValue: initialValues?.feedingDifficulty,
            autofocus: true,
            onSaved: (_) => onSaved(),
          ),
        ),
      ],
    );
  }
}
