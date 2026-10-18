import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_page_action_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/sign_up_last_stroke_text.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/sign_up_step_form.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpStepLastStroke extends StatefulWidget {
  const SignUpStepLastStroke({super.key});

  @override
  State<SignUpStepLastStroke> createState() => _SignUpStepLastStrokeState();
}

class _SignUpStepLastStrokeState extends State<SignUpStepLastStroke> {
  SurvivorLastStroke? selectedLastStroke;

  @override
  void initState() {
    super.initState();

    final lastStroke = context
        .read<SignUpSurvivorFormCubit>()
        .fields
        .lastStroke;
    if (lastStroke == null) {
      context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
    }

    setState(() {
      selectedLastStroke = lastStroke;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 32, right: 16, bottom: 16),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepLastStrokeTitle,
          child: SelectableList<SurvivorLastStroke, SurvivorLastStroke?>(
            physics: const NeverScrollableScrollPhysics(),
            items: SurvivorLastStroke.values,
            itemBuilder: (context, lastStroke, selected, onTap) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: AssistiveUIRadio<SurvivorLastStroke?>(
                  value: lastStroke,
                  groupValue: selectedLastStroke,
                  onChanged: (_) => onTap?.call(),
                ),
                title: SignUpLastStrokeText(lastStroke: lastStroke),
                selected: selected,
                onTap: onTap,
              ),
            ),
            valueSelector: (lastStroke) => lastStroke,
            selectedValue: selectedLastStroke,
            onItemSelected: (lastStroke) => setState(() {
              context.read<SignUpSurvivorPageActionCubit>().setActionNext();
              context.read<SignUpSurvivorFormCubit>().fields.lastStroke =
                  lastStroke;
              selectedLastStroke = lastStroke;
            }),
            onItemDeselected: (_) => setState(() {
              context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
              context.read<SignUpSurvivorFormCubit>().fields.lastStroke = null;
              selectedLastStroke = null;
            }),
          ),
        ),
      ),
    );
  }
}
