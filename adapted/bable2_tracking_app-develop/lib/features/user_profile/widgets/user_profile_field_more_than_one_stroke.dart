import 'package:bable2_tracking_app/features/user_profile/cubit/user_profile_cubit.dart';
import 'package:bable2_tracking_app/features/user_profile/enums/enums.dart';
import 'package:bable2_tracking_app/features/user_profile/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserProfileFieldMoreThanOneStroke extends StatefulWidget {
  const UserProfileFieldMoreThanOneStroke({required this.initialValue, super.key});

  final bool? initialValue;

  @override
  State<UserProfileFieldMoreThanOneStroke> createState() => _UserProfileFieldMoreThanOneStrokeState();
}

class _UserProfileFieldMoreThanOneStrokeState extends State<UserProfileFieldMoreThanOneStroke> {
  SurvivorMoreThanOneStroke? selectedMoreThanOneStroke;

  @override
  void initState() {
    super.initState();

    SurvivorMoreThanOneStroke? moreThanOneStroke;
    if (widget.initialValue ?? false) {
      moreThanOneStroke = SurvivorMoreThanOneStroke.yes;
    } else if (widget.initialValue == false) {
      moreThanOneStroke = SurvivorMoreThanOneStroke.no;
    }

    context.read<UserProfileCubit>().userProfileFields.survivorMoreThanOneStroke = moreThanOneStroke;
    setState(() {
      selectedMoreThanOneStroke = moreThanOneStroke;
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
              l10n.userProfileFieldMoreThanOneStrokeTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            SelectableList<SurvivorMoreThanOneStroke, SurvivorMoreThanOneStroke?>(
              physics: const NeverScrollableScrollPhysics(),
              items: SurvivorMoreThanOneStroke.values,
              itemBuilder: (context, moreThanOneStroke, selected, onTap) => ListTile(
                leading: AssistiveUIRadio<SurvivorMoreThanOneStroke?>(
                  value: moreThanOneStroke,
                  groupValue: selectedMoreThanOneStroke,
                  onChanged: (_) => onTap?.call(),
                ),
                title: UserProfileMoreThanOneStrokeText(moreThanOneStroke: moreThanOneStroke),
                selected: selected,
                onTap: onTap,
              ),
              valueSelector: (moreThanOneStroke) => moreThanOneStroke,
              selectedValue: selectedMoreThanOneStroke,
              onItemSelected: (moreThanOneStroke) => setState(() {
                context.read<UserProfileCubit>().userProfileFields.survivorMoreThanOneStroke =
                    moreThanOneStroke;
                selectedMoreThanOneStroke = moreThanOneStroke;
              }),
              onItemDeselected: (_) => setState(() {
                context.read<UserProfileCubit>().userProfileFields.survivorMoreThanOneStroke = null;
                selectedMoreThanOneStroke = null;
              }),
            ),
          ],
        ),
      ),
    );
  }
}
