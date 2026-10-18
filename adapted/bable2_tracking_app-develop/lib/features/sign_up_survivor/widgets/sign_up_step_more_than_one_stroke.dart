import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_page_action_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/enums/survivor_more_than_one_stroke.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpStepMoreThanOneStroke extends StatefulWidget {
  const SignUpStepMoreThanOneStroke({super.key});

  @override
  State<SignUpStepMoreThanOneStroke> createState() =>
      _SignUpStepMoreThanOneStrokeState();
}

class _SignUpStepMoreThanOneStrokeState
    extends State<SignUpStepMoreThanOneStroke> {
  SurvivorMoreThanOneStroke? selectedMoreThanOneStroke;

  @override
  void initState() {
    super.initState();

    final moreThanOneStroke = context
        .read<SignUpSurvivorFormCubit>()
        .fields
        .moreThanOneStroke;
    if (moreThanOneStroke == null) {
      context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
    }

    setState(() {
      selectedMoreThanOneStroke = moreThanOneStroke;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 32, right: 16, bottom: 16),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepMoreThanOneStrokeTitle,
          child:
              SelectableList<
                SurvivorMoreThanOneStroke,
                SurvivorMoreThanOneStroke?
              >(
                physics: const NeverScrollableScrollPhysics(),
                items: SurvivorMoreThanOneStroke.values,
                itemBuilder: (context, moreThanOneStroke, selected, onTap) =>
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: AssistiveUIRadio<SurvivorMoreThanOneStroke?>(
                          value: moreThanOneStroke,
                          groupValue: selectedMoreThanOneStroke,
                          onChanged: (_) => onTap?.call(),
                        ),
                        title: SignUpMoreThanOneStrokeText(
                          moreThanOneStroke: moreThanOneStroke,
                        ),
                        selected: selected,
                        onTap: onTap,
                      ),
                    ),
                valueSelector: (moreThanOneStroke) => moreThanOneStroke,
                selectedValue: selectedMoreThanOneStroke,
                onItemSelected: (moreThanOneStroke) => setState(() {
                  context.read<SignUpSurvivorPageActionCubit>().setActionNext();
                  context
                          .read<SignUpSurvivorFormCubit>()
                          .fields
                          .moreThanOneStroke =
                      moreThanOneStroke;
                  selectedMoreThanOneStroke = moreThanOneStroke;
                }),
                onItemDeselected: (_) => setState(() {
                  context.read<SignUpSurvivorPageActionCubit>().setActionSkip();
                  context
                          .read<SignUpSurvivorFormCubit>()
                          .fields
                          .moreThanOneStroke =
                      null;
                  selectedMoreThanOneStroke = null;
                }),
              ),
        ),
      ),
    );
  }
}
