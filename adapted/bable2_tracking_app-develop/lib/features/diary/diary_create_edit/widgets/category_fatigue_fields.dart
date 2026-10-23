import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/app/widgets/dropdown_no_highlight_theme.dart';
import 'package:bable2_tracking_app/features/diary/diary_create_edit/cubit/diary_create_edit_cubit.dart';
import 'package:bable2_tracking_app/features/diary/widgets/diary_entry_fatigue_state_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class CategoryFatigueFields extends StatelessWidget {
  const CategoryFatigueFields({
    required this.formKey,
    required this.initialValues,
    super.key,
  });

  final GlobalKey<FormBuilderState> formKey;
  final DiaryEntryFatigue? initialValues;

  List<DropdownMenuItem<DiaryEntryFatigueState>> _buildFatigueItems() {
    return DiaryEntryFatigueState.values
        .map(
          (fatigueState) => DropdownMenuItem(
            value: fatigueState,
            child: DiaryEntryFatigueStateText(fatigueState: fatigueState),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void onSaved() {
      final extraFieldFatigueState =
          formKey.currentState?.fields['extra_field_fatigue_state']?.value
              as DiaryEntryFatigueState?;

      final extraFields = CreateUpdateDiaryEntryExtraFields.fatigueState(
        fatigueState: extraFieldFatigueState ?? DiaryEntryFatigueState.notTired,
      );

      context.read<DiaryCreateEditCubit>().diaryFields.extraFields =
          extraFields;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        DropdownNoHighlightTheme(
          child: FormBuilderDropdown<DiaryEntryFatigueState>(
            name: 'extra_field_fatigue_state',
            items: _buildFatigueItems(),
            decoration: InputDecoration(
              labelText: l10n.diaryExtraFieldFatigueStateLabel,
            ),
            validator: FormBuilderValidators.required(),
            initialValue: initialValues?.fatigueState,
            autofocus: true,
            onSaved: (_) => onSaved(),
          ),
        ),
      ],
    );
  }
}
