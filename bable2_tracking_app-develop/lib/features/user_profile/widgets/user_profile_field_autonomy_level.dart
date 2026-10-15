import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/user_profile/cubit/user_profile_cubit.dart';
import 'package:bable2_tracking_app/features/user_profile/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserProfileFieldAutonomyLevel extends StatefulWidget {
  const UserProfileFieldAutonomyLevel({
    required this.initialValue,
    super.key,
  });

  final SurvivorAutonomyLevel? initialValue;

  @override
  State<UserProfileFieldAutonomyLevel> createState() =>
      _UserProfileFieldAutonomyLevelState();
}

class _UserProfileFieldAutonomyLevelState
    extends State<UserProfileFieldAutonomyLevel> {
  SurvivorAutonomyLevel? selectedAutonomyLevel;

  @override
  void initState() {
    super.initState();

    context.read<UserProfileCubit>().userProfileFields.survivorAutonomyLevel =
        widget.initialValue;
    setState(() {
      selectedAutonomyLevel = widget.initialValue;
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
              l10n.userProfileFieldAutonomyLevelTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            SelectableList<SurvivorAutonomyLevel, SurvivorAutonomyLevel?>(
              physics: const NeverScrollableScrollPhysics(),
              items: SurvivorAutonomyLevel.values,
              itemBuilder: (context, autonomyLevel, selected, onTap) =>
                  ListTile(
                leading: AssistiveUIRadio<SurvivorAutonomyLevel?>(
                  value: autonomyLevel,
                  groupValue: selectedAutonomyLevel,
                  onChanged: (_) => onTap?.call(),
                ),
                title: UserProfileAutonomyLevelText(
                  autonomyLevel: autonomyLevel,
                ),
                subtitle: UserProfileAutonomyLevelDescriptionText(
                  autonomyLevel: autonomyLevel,
                ),
                selected: selected,
                onTap: onTap,
              ),
              valueSelector: (autonomyLevel) => autonomyLevel,
              selectedValue: selectedAutonomyLevel,
              onItemSelected: (autonomyLevel) => setState(() {
                context
                    .read<UserProfileCubit>()
                    .userProfileFields
                    .survivorAutonomyLevel = autonomyLevel;
                selectedAutonomyLevel = autonomyLevel;
              }),
              onItemDeselected: (_) => setState(() {
                context
                    .read<UserProfileCubit>()
                    .userProfileFields
                    .survivorAutonomyLevel = null;
                selectedAutonomyLevel = null;
              }),
            ),
          ],
        ),
      ),
    );
  }
}
