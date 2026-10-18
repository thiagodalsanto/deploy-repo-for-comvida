import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_page_action_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/sign_up_gender_text.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/sign_up_step_form.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpStepGender extends StatefulWidget {
  const SignUpStepGender({super.key});

  @override
  State<SignUpStepGender> createState() => _SignUpStepGenderState();
}

class _SignUpStepGenderState extends State<SignUpStepGender> {
  UserGender? selectedGender;

  @override
  void initState() {
    super.initState();

    final gender = context.read<SignUpSurvivorFormCubit>().fields.gender;
    if (gender == null) {
      context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
    }

    setState(() {
      selectedGender = gender;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 32, right: 16, bottom: 16),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepGenderTitle,
          child: SelectableList<UserGender, UserGender?>(
            physics: const NeverScrollableScrollPhysics(),
            items: UserGender.values,
            itemBuilder: (context, gender, selected, onTap) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: AssistiveUIRadio<UserGender?>(
                  value: gender,
                  groupValue: selectedGender,
                  onChanged: (_) => onTap?.call(),
                ),
                title: SignUpGenderText(gender: gender),
                selected: selected,
                onTap: onTap,
              ),
            ),
            valueSelector: (gender) => gender,
            selectedValue: selectedGender,
            onItemSelected: (gender) => setState(() {
              context.read<SignUpSurvivorPageActionCubit>().setActionNext();
              context.read<SignUpSurvivorFormCubit>().fields.gender = gender;
              selectedGender = gender;
            }),
            onItemDeselected: (_) => setState(() {
              context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
              context.read<SignUpSurvivorFormCubit>().fields.gender = null;
              selectedGender = null;
            }),
          ),
        ),
      ),
    );
  }
}
