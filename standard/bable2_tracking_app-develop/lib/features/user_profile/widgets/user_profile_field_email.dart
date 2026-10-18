import 'package:bable2_tracking_app/features/user_profile/cubit/user_profile_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserProfileFieldEmail extends StatelessWidget {
  const UserProfileFieldEmail({required this.initialValue, super.key});

  final String? initialValue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return FormEmailField(
      name: 'email',
      labelText: l10n.userProfileFieldEmailLabel,
      textInputAction: TextInputAction.next,
      initialValue: initialValue,
      autofocus: true,
      onSaved: (newValue) =>
          context.read<UserProfileCubit>().userProfileFields.email = newValue,
    );
  }
}
