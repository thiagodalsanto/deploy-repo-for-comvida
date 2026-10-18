import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_page_action_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpStepAutonomyLevel extends StatefulWidget {
  const SignUpStepAutonomyLevel({super.key});

  @override
  State<SignUpStepAutonomyLevel> createState() =>
      _SignUpStepAutonomyLevelState();
}

class _SignUpStepAutonomyLevelState extends State<SignUpStepAutonomyLevel> {
  SurvivorAutonomyLevel? selectedAutonomyLevel;

  @override
  void initState() {
    super.initState();

    final autonomyLevel = context
        .read<SignUpSurvivorFormCubit>()
        .fields
        .autonomyLevel;
    if (autonomyLevel == null) {
      context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
    }

    setState(() {
      selectedAutonomyLevel = autonomyLevel;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 32, right: 16, bottom: 16),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepAutonomyLevelTitle,
          child: SelectableList<SurvivorAutonomyLevel, SurvivorAutonomyLevel?>(
            physics: const NeverScrollableScrollPhysics(),
            items: SurvivorAutonomyLevel.values,
            itemBuilder: (context, autonomyLevel, selected, onTap) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: AssistiveUIRadio<SurvivorAutonomyLevel?>(
                  value: autonomyLevel,
                  groupValue: selectedAutonomyLevel,
                  onChanged: (_) => onTap?.call(),
                ),
                title: SignUpAutonomyLevelText(autonomyLevel: autonomyLevel),
                subtitle: SignUpAutonomyLevelDescriptionText(
                  autonomyLevel: autonomyLevel,
                ),
                selected: selected,
                onTap: onTap,
              ),
            ),
            valueSelector: (autonomyLevel) => autonomyLevel,
            selectedValue: selectedAutonomyLevel,
            onItemSelected: (autonomyLevel) => setState(() {
              context.read<SignUpSurvivorPageActionCubit>().setActionNext();
              context.read<SignUpSurvivorFormCubit>().fields.autonomyLevel =
                  autonomyLevel;
              selectedAutonomyLevel = autonomyLevel;
            }),
            onItemDeselected: (_) => setState(() {
              context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
              context.read<SignUpSurvivorFormCubit>().fields.autonomyLevel =
                  null;
              selectedAutonomyLevel = null;
            }),
          ),
        ),
      ),
    );
  }
}
