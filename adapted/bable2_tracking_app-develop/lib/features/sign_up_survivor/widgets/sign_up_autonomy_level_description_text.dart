import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class SignUpAutonomyLevelDescriptionText extends StatelessWidget {
  const SignUpAutonomyLevelDescriptionText({
    required this.autonomyLevel,
    super.key,
    this.style,
  });

  final SurvivorAutonomyLevel autonomyLevel;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String autonomyLevelDescriptionToString() {
      switch (autonomyLevel) {
        case SurvivorAutonomyLevel.symptomsWithoutSignificantDisability:
          return l10n
              .survivorAutonomyLevelSymptomsWithoutSignificantDisabilityDescription;
        case SurvivorAutonomyLevel.mildDisability:
          return l10n.survivorAutonomyLevelMildDisabilityDescription;
        case SurvivorAutonomyLevel.moderateDisability:
          return l10n.survivorAutonomyLevelModerateDisabilityDescription;
        case SurvivorAutonomyLevel.majorDisability:
          return l10n.survivorAutonomyLevelMajorDisabilityDescription;
        case SurvivorAutonomyLevel.severeDisability:
          return l10n.survivorAutonomyLevelSevereDisabilityDescription;
      }
    }

    return Text(autonomyLevelDescriptionToString(), style: style);
  }
}
