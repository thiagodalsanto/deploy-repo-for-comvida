import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class HomeUserTypeText extends StatelessWidget {
  const HomeUserTypeText({
    required this.userType,
    super.key,
    this.style,
  });

  final UserType userType;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String userTypeToString() {
      switch (userType) {
        case UserType.survivor:
          return l10n.userTypeSurvivor;
        case UserType.caregiver:
          return l10n.userTypeCaregiver;
        case UserType.professional:
          return l10n.userTypeHealthcareProfessional;
        case UserType.admin:
          return l10n.userTypeAdmin;
      }
    }

    return Text(userTypeToString(), style: style);
  }
}
