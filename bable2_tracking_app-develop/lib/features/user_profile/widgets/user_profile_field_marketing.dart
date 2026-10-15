import 'package:bable2_tracking_app/features/user_profile/cubit/user_profile_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class UserProfileFieldMarketing extends StatelessWidget {
  const UserProfileFieldMarketing({required this.initialValue, super.key});

  final bool? initialValue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return FormBuilderField<bool>(
      name: 'marketing',
      initialValue: initialValue ?? false,
      onSaved: (newValue) =>
          context.read<UserProfileCubit>().userProfileFields.acceptedMarketing = newValue,
      builder: (field) => Row(
        children: [
          AssistiveUICheckbox(
            initialChecked: field.value ?? false,
            onChanged: (value) => field.didChange(value),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: l10n.userProfileFieldMarketingAcceptText1,
                style: Theme.of(context).textTheme.bodyMedium,
                children: <TextSpan>[
                  TextSpan(
                    text: l10n.privacyNote,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(decoration: TextDecoration.underline),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        context.beamToNamed(RouterRoutes.privacyNote());
                      },
                  ),
                  TextSpan(
                    text: l10n.userProfileFieldMarketingAcceptText2,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
