import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class UserProfileGenderText extends StatelessWidget {
  const UserProfileGenderText({
    required this.gender,
    super.key,
    this.style,
  });

  final UserGender gender;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String genderToString() {
      switch (gender) {
        case UserGender.female:
          return l10n.userGenderFemale;
        case UserGender.male:
          return l10n.userGenderMale;
        case UserGender.other:
          return l10n.userGenderOther;
      }
    }

    return Text(genderToString(), style: style);
  }
}
