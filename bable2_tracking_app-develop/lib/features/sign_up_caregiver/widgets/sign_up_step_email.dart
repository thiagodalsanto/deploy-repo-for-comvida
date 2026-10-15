import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_validation_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
// import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class SignUpStepEmail extends StatelessWidget {
  const SignUpStepEmail({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 32, right: 16, bottom: 16),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepEmailTitle,
          child:
              // FormEmailField(
              //   name: 'email',
              //   labelText: l10n.signUpStepEmailLabel,
              //   initialValue: context.read<SignUpCaregiverFormCubit>().fields.email,
              //   autofocus: true,
              //   onSaved: (newValue) => context.read<SignUpCaregiverFormCubit>().fields.email = newValue,
              //   onSubmitted: (_) => context.read<SignUpCaregiverValidationCubit>().requestValidation(),
              // ),
              AssistiveUITextField(
                color: Theme.of(context).colorScheme.primary,
                padding: 0,
                width: double.infinity,
                height: 60,
                label: l10n.signUpStepEmailLabel,
                autofocus: true,
                isPassword: false,
                validator: FormBuilderValidators.compose([
                  FormBuilderValidators.required(),
                  FormBuilderValidators.email(),
                ]),
                initialValue: context.read<SignUpCaregiverFormCubit>().fields.email,
                textInputAction: TextInputAction.done,
                prefixIconData: Icons.email,
                onSaved: (newValue) => context.read<SignUpCaregiverFormCubit>().fields.email = newValue,
                onSubmitted: (_) => context.read<SignUpCaregiverValidationCubit>().requestValidation(),
              ),
        ),
      ),
    );
  }
}
