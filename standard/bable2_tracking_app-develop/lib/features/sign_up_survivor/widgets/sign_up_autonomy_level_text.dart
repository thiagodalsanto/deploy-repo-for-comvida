import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class SignUpAutonomyLevelText extends StatelessWidget {
  const SignUpAutonomyLevelText({
    required this.autonomyLevel,
    super.key,
    this.style,
  });

  final SurvivorAutonomyLevel autonomyLevel;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String autonomyLevelToString() {
      switch (autonomyLevel) {
        case SurvivorAutonomyLevel.symptomsWithoutSignificantDisability:
          return l10n.survivorAutonomyLevelSymptomsWithoutSignificantDisability;
        case SurvivorAutonomyLevel.mildDisability:
          return l10n.survivorAutonomyLevelMildDisability;
        case SurvivorAutonomyLevel.moderateDisability:
          return l10n.survivorAutonomyLevelModerateDisability;
        case SurvivorAutonomyLevel.majorDisability:
          return l10n.survivorAutonomyLevelMajorDisability;
        case SurvivorAutonomyLevel.severeDisability:
          return l10n.survivorAutonomyLevelSevereDisability;
      }
    }

    return Text(autonomyLevelToString(), style: style);
  }
}
