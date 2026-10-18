import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_page_action_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/sign_up_age_group_text.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/sign_up_step_form.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpStepAgeGroup extends StatefulWidget {
  const SignUpStepAgeGroup({super.key});

  @override
  State<SignUpStepAgeGroup> createState() => _SignUpStepAgeGroupState();
}

class _SignUpStepAgeGroupState extends State<SignUpStepAgeGroup> {
  UserAgeGroup? selectedAgeGroup;

  @override
  void initState() {
    super.initState();

    final ageGroup = context.read<SignUpSurvivorFormCubit>().fields.ageGroup;
    if (ageGroup == null) {
      context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
    }

    setState(() {
      selectedAgeGroup = ageGroup;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 32, right: 16, bottom: 16),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepAgeGroupTitle,
          child: SelectableList<UserAgeGroup, UserAgeGroup?>(
            physics: const NeverScrollableScrollPhysics(),
            items: UserAgeGroup.values,
            itemBuilder: (context, ageGroup, selected, onTap) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: AssistiveUIRadio<UserAgeGroup?>(
                  value: ageGroup,
                  groupValue: selectedAgeGroup,
                  onChanged: (_) => onTap?.call(),
                ),
                title: SignUpAgeGroupText(ageGroup: ageGroup),
                selected: selected,
                onTap: onTap,
              ),
            ),
            valueSelector: (ageGroup) => ageGroup,
            selectedValue: selectedAgeGroup,
            onItemSelected: (ageGroup) => setState(() {
              context.read<SignUpSurvivorPageActionCubit>().setActionNext();
              context.read<SignUpSurvivorFormCubit>().fields.ageGroup =
                  ageGroup;
              selectedAgeGroup = ageGroup;
            }),
            onItemDeselected: (_) => setState(() {
              context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
              context.read<SignUpSurvivorFormCubit>().fields.ageGroup = null;
              selectedAgeGroup = null;
            }),
          ),
        ),
      ),
    );
  }
}
