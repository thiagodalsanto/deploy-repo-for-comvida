import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/widgets/sign_up_step_form.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class SignUpStepPrivacy extends StatelessWidget {
  const SignUpStepPrivacy({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    Widget buildAcceptanceCheckbox({
      required String name,
      required Widget title,
      required bool? initialValue,
      required ValueChanged<bool?> onSaved,
      FormFieldValidator<bool>? validator,
    }) {
      return FormBuilderField<bool>(
        name: name,
        initialValue: initialValue ?? false,
        validator: validator,
        onSaved: onSaved,
        builder: (field) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AssistiveUICheckbox(
                  initialChecked: field.value ?? false,
                  onChanged: (value) => field.didChange(value),
                ),
                Expanded(child: title),
              ],
            ),
            if (field.errorText != null)
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 4),
                child: Text(
                  field.errorText!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(
        left: 16,
        top: 32,
        right: 16,
        bottom: 16,
      ),
      child: SingleChildScrollView(
        child: SignUpStepForm(
          title: l10n.signUpStepPrivacyTitle,
          child: Column(
            children: [
              buildAcceptanceCheckbox(
                name: 'privacy',
                title: RichText(
                  text: TextSpan(
                    text: l10n.privacyNoteAcceptText1,
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: <TextSpan>[
                      TextSpan(
                        text: l10n.privacyNote,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              decoration: TextDecoration.underline,
                            ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.beamToNamed(
                              RouterRoutes.privacyNote(),
                            );
                          },
                      ),
                      TextSpan(
                        text: l10n.privacyNoteAcceptText2,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                validator: FormBuilderValidators.equal(
                  true,
                  errorText: l10n.privacyNoteAcceptError,
                ),
                initialValue:
                    context.read<SignUpCaregiverFormCubit>().fields.privacy,
                onSaved: (newValue) =>
                    context.read<SignUpCaregiverFormCubit>().fields.privacy =
                        newValue,
              ),
              buildAcceptanceCheckbox(
                name: 'marketing',
                title: RichText(
                  text: TextSpan(
                    text: l10n.privacyMarketingAcceptText1,
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: <TextSpan>[
                      TextSpan(
                        text: l10n.privacyNote,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              decoration: TextDecoration.underline,
                            ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.beamToNamed(
                              RouterRoutes.privacyNote(),
                            );
                          },
                      ),
                      TextSpan(
                        text: l10n.privacyMarketingAcceptText2,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                initialValue:
                    context.read<SignUpCaregiverFormCubit>().fields.marketing,
                onSaved: (newValue) =>
                    context.read<SignUpCaregiverFormCubit>().fields.marketing =
                        newValue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
