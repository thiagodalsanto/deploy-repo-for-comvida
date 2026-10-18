import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class UserProfileAgeGroupText extends StatelessWidget {
  const UserProfileAgeGroupText({
    required this.ageGroup,
    super.key,
    this.style,
  });

  final UserAgeGroup ageGroup;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    String ageGroupToString() {
      switch (ageGroup) {
        case UserAgeGroup.lessThan21:
          return l10n.signUpAgeGroupLessThan21;
        case UserAgeGroup.between21And30:
          return l10n.signUpAgeGroupBetween21And30;
        case UserAgeGroup.between31And40:
          return l10n.signUpAgeGroupBetween31And40;
        case UserAgeGroup.between41And50:
          return l10n.signUpAgeGroupBetween41And50;
        case UserAgeGroup.between51And60:
          return l10n.signUpAgeGroupBetween51And60;
        case UserAgeGroup.between61And70:
          return l10n.signUpAgeGroupBetween61And70;
        case UserAgeGroup.between71And80:
          return l10n.signUpAgeGroupBetween71And80;
        case UserAgeGroup.moreThan80:
          return l10n.signUpAgeGroupMoreThan80;
      }
    }

    return Text(ageGroupToString(), style: style);
  }
}
