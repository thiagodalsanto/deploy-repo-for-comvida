import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/user_profile/user_profile.dart';
import 'package:bable2_tracking_app/features/user_profile/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserProfileFieldAgeGroup extends StatefulWidget {
  const UserProfileFieldAgeGroup({
    required this.initialValue,
    super.key,
  });

  final UserAgeGroup? initialValue;

  @override
  State<UserProfileFieldAgeGroup> createState() =>
      _UserProfileFieldAgeGroupState();
}

class _UserProfileFieldAgeGroupState extends State<UserProfileFieldAgeGroup> {
  UserAgeGroup? selectedAgeGroup;

  @override
  void initState() {
    super.initState();

    context.read<UserProfileCubit>().userProfileFields.survivorAgeGroup =
        widget.initialValue;
    setState(() {
      selectedAgeGroup = widget.initialValue;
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
              l10n.userProfileFieldAgeGroupLabel,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            SelectableList<UserAgeGroup, UserAgeGroup?>(
              physics: const NeverScrollableScrollPhysics(),
              items: UserAgeGroup.values,
              itemBuilder: (context, ageGroup, selected, onTap) => ListTile(
                leading: AssistiveUIRadio<UserAgeGroup?>(
                  value: ageGroup,
                  groupValue: selectedAgeGroup,
                  onChanged: (_) => onTap?.call(),
                ),
                title: UserProfileAgeGroupText(ageGroup: ageGroup),
                selected: selected,
                onTap: onTap,
              ),
              valueSelector: (ageGroup) => ageGroup,
              selectedValue: selectedAgeGroup,
              onItemSelected: (ageGroup) => setState(() {
                context
                    .read<UserProfileCubit>()
                    .userProfileFields
                    .survivorAgeGroup = ageGroup;
                selectedAgeGroup = ageGroup;
              }),
              onItemDeselected: (_) => setState(() {
                context
                    .read<UserProfileCubit>()
                    .userProfileFields
                    .survivorAgeGroup = null;
                selectedAgeGroup = null;
              }),
            ),
          ],
        ),
      ),
    );
  }
}
