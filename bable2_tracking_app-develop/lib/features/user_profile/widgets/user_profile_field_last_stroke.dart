import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/user_profile/cubit/user_profile_cubit.dart';
import 'package:bable2_tracking_app/features/user_profile/widgets/user_profile_last_stroke_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserProfileFieldLastStroke extends StatefulWidget {
  const UserProfileFieldLastStroke({
    required this.initialValue,
    super.key,
  });

  final SurvivorLastStroke? initialValue;

  @override
  State<UserProfileFieldLastStroke> createState() =>
      _UserProfileFieldLastStrokeState();
}

class _UserProfileFieldLastStrokeState
    extends State<UserProfileFieldLastStroke> {
  SurvivorLastStroke? selectedLastStroke;

  @override
  void initState() {
    super.initState();

    context.read<UserProfileCubit>().userProfileFields.survivorLastStroke =
        widget.initialValue;
    setState(() {
      selectedLastStroke = widget.initialValue;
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
              l10n.userProfileFieldLastStrokeTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            SelectableList<SurvivorLastStroke, SurvivorLastStroke?>(
              physics: const NeverScrollableScrollPhysics(),
              items: SurvivorLastStroke.values,
              itemBuilder: (context, lastStroke, selected, onTap) => ListTile(
                leading: AssistiveUIRadio<SurvivorLastStroke?>(
                  value: lastStroke,
                  groupValue: selectedLastStroke,
                  onChanged: (_) => onTap?.call(),
                ),
                title: UserProfileLastStrokeText(lastStroke: lastStroke),
                selected: selected,
                onTap: onTap,
              ),
              valueSelector: (lastStroke) => lastStroke,
              selectedValue: selectedLastStroke,
              onItemSelected: (lastStroke) => setState(() {
                context
                    .read<UserProfileCubit>()
                    .userProfileFields
                    .survivorLastStroke = lastStroke;
                selectedLastStroke = lastStroke;
              }),
              onItemDeselected: (_) => setState(() {
                context
                    .read<UserProfileCubit>()
                    .userProfileFields
                    .survivorLastStroke = null;
                selectedLastStroke = null;
              }),
            ),
          ],
        ),
      ),
    );
  }
}
