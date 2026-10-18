import 'package:bable2_tracking_app/features/user_profile/enums/enums.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class UserProfileMoreThanOneStrokeText extends StatelessWidget {
  const UserProfileMoreThanOneStrokeText({
    required this.moreThanOneStroke,
    super.key,
    this.style,
  });

  final SurvivorMoreThanOneStroke moreThanOneStroke;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String moreThanOneStrokeToString() {
      switch (moreThanOneStroke) {
        case SurvivorMoreThanOneStroke.yes:
          return l10n.labelYes;
        case SurvivorMoreThanOneStroke.no:
          return l10n.labelNo;
      }
    }

    return Text(moreThanOneStrokeToString(), style: style);
  }
}
