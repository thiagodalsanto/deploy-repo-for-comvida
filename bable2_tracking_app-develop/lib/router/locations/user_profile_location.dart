import 'package:bable2_tracking_app/features/user_profile/view/user_profile_page.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class UserProfileLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.userProfileBasePath}',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('user-profile'),
        type: BeamPageType.cupertino,
        child: UserProfilePage(),
      ),
    ];

    return pages;
  }
}
