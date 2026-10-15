import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_validation_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class SignUpStepName extends StatelessWidget {
  const SignUpStepName({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 32, right: 16, bottom: 16),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepNameTitle,
          child: FormBuilderTextField(
            name: 'name',
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.text_fields),
              labelText: l10n.signUpStepNameLabel,
            ),
            validator: FormBuilderValidators.required(),
            keyboardType: TextInputType.name,
            initialValue: context.read<SignUpCaregiverFormCubit>().fields.name,
            autofocus: true,
            onSaved: (newValue) => context.read<SignUpCaregiverFormCubit>().fields.name = newValue,
            onSubmitted: (_) => context.read<SignUpCaregiverValidationCubit>().requestValidation(),
          ),
        ),
      ),
    );
  }
}
