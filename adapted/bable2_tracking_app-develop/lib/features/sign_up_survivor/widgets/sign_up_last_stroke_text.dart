import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class SignUpLastStrokeText extends StatelessWidget {
  const SignUpLastStrokeText({
    required this.lastStroke,
    super.key,
    this.style,
  });

  final SurvivorLastStroke lastStroke;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String lastStrokeToString() {
      switch (lastStroke) {
        case SurvivorLastStroke.lessThan1Month:
          return l10n.survivorLastStrokeLessThan1Month;
        case SurvivorLastStroke.lessThan3Months:
          return l10n.survivorLastStrokeLessThan3Months;
        case SurvivorLastStroke.lessThan6Months:
          return l10n.survivorLastStrokeLessThan6Months;
        case SurvivorLastStroke.lessThan1Year:
          return l10n.survivorLastStrokeLessThan1Year;
        case SurvivorLastStroke.lessThan2Years:
          return l10n.survivorLastStrokeLessThan2Years;
        case SurvivorLastStroke.moreThan2Years:
          return l10n.survivorLastStrokeMoreThan2Years;
      }
    }

    return Text(lastStrokeToString(), style: style);
  }
}
