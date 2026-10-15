import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/user_profile/cubit/user_profile_cubit.dart';
import 'package:bable2_tracking_app/features/user_profile/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserProfileFieldGender extends StatefulWidget {
  const UserProfileFieldGender({
    required this.initialValue,
    super.key,
  });

  final UserGender? initialValue;

  @override
  State<UserProfileFieldGender> createState() => _UserProfileFieldGenderState();
}

class _UserProfileFieldGenderState extends State<UserProfileFieldGender> {
  UserGender? selectedGender;

  @override
  void initState() {
    super.initState();

    context.read<UserProfileCubit>().userProfileFields.survivorGender =
        widget.initialValue;
    setState(() {
      selectedGender = widget.initialValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.userProfileFieldGenderTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            SelectableList<UserGender, UserGender?>(
              physics: const NeverScrollableScrollPhysics(),
              items: UserGender.values,
              itemBuilder: (context, gender, selected, onTap) => ListTile(
                leading: AssistiveUIRadio<UserGender?>(
                  value: gender,
                  groupValue: selectedGender,
                  onChanged: (_) => onTap?.call(),
                ),
                title: UserProfileGenderText(gender: gender),
                selected: selected,
                onTap: onTap,
              ),
              valueSelector: (gender) => gender,
              selectedValue: selectedGender,
              onItemSelected: (gender) => setState(() {
                context
                    .read<UserProfileCubit>()
                    .userProfileFields
                    .survivorGender = gender;
                selectedGender = gender;
              }),
              onItemDeselected: (_) => setState(() {
                context
                    .read<UserProfileCubit>()
                    .userProfileFields
                    .survivorGender = null;
                selectedGender = null;
              }),
            ),
          ],
        ),
      ),
    );
  }
}
