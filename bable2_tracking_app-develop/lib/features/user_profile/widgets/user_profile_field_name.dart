import 'package:bable2_tracking_app/features/user_profile/cubit/user_profile_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class UserProfileFieldName extends StatelessWidget {
  const UserProfileFieldName({
    required this.initialValue,
    super.key,
  });

  final String? initialValue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return FormBuilderTextField(
      name: 'name',
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.text_fields),
        labelText: l10n.userProfileFieldNameLabel,
      ),
      validator: FormBuilderValidators.required(),
      keyboardType: TextInputType.name,
      initialValue: initialValue,
      onSaved: (newValue) =>
          context.read<UserProfileCubit>().userProfileFields.name = newValue,
    );
  }
}
