import 'package:bable2_tracking_app/features/caregiver_home/view/caregiver_home_page.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class CaregiverHomeLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.caregiverHomeBasePath}',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('caregiver-home'),
        type: BeamPageType.cupertino,
        child: CaregiverHomePage(),
      ),
    ];

    return pages;
  }
}
