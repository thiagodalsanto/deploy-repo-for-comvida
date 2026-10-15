import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_validation_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/sign_up_step_form.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
// import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpStepPassword extends StatelessWidget {
  const SignUpStepPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 32, right: 16, bottom: 16),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepPasswordTitle,
          subtitle: l10n.signUpStepPasswordSubtitle,
          child:
              // FormPasswordField(
              //   name: 'password',
              //   labelText: l10n.signUpStepPasswordLabel,
              //   hintString: PasswordHintString(
              //     hasMinLengthEight: l10n.signUpPasswordHintHasMinLengthEight,
              //     hasOneLowercase: l10n.signUpPasswordHintHasOneLowercase,
              //     hasOneUppercase: l10n.signUpPasswordHintHasOneUppercase,
              //     hasOneNumber: l10n.signUpPasswordHintHasOneNumber,
              //     hasOneSymbol: l10n.signUpPasswordHintHasOneSymbol,
              //     errorPasswordRequirementsNotMeet:
              //         l10n.signUpPasswordErrorPasswordRequirementsNotMeet,
              //   ),
              //   initialValue:
              //       context.read<SignUpSurvivorFormCubit>().fields.password,
              //   autofocus: true,
              //   onSaved: (newValue) => context
              //       .read<SignUpSurvivorFormCubit>()
              //       .fields
              //       .password = newValue,
              //   onSubmitted: (_) => context
              //       .read<SignUpSurvivorValidationCubit>()
              //       .requestValidation(),
              // ),
              AssistiveUITextField(
                color: Theme.of(context).colorScheme.primary,
                padding: 0,
                width: double.infinity,
                height: 60,
                label: l10n.signUpStepPasswordLabel,
                hintString: PasswordHintString(
                  hasMinLengthEight: l10n.signUpPasswordHintHasMinLengthEight,
                  hasOneLowercase: l10n.signUpPasswordHintHasOneLowercase,
                  hasOneUppercase: l10n.signUpPasswordHintHasOneUppercase,
                  hasOneNumber: l10n.signUpPasswordHintHasOneNumber,
                  hasOneSymbol: l10n.signUpPasswordHintHasOneSymbol,
                  errorPasswordRequirementsNotMeet: l10n.signUpPasswordErrorPasswordRequirementsNotMeet,
                ),
                autofocus: true,
                isPassword: true,
                initialValue: context.read<SignUpSurvivorFormCubit>().fields.password,
                textInputAction: TextInputAction.done,
                prefixIconData: Icons.password,
                onSaved: (newValue) =>
                    context.read<SignUpSurvivorFormCubit>().fields.password = newValue,
                onSubmitted: (_) => context.read<SignUpSurvivorValidationCubit>().requestValidation(),
              ),
        ),
      ),
    );
  }
}
