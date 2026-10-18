import 'package:bable2_tracking_app/features/sign_up_survivor/enums/survivor_more_than_one_stroke.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class SignUpMoreThanOneStrokeText extends StatelessWidget {
  const SignUpMoreThanOneStrokeText({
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
