import 'package:bable2_tracking_app/features/onboarding/onboarding.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class OnboardingLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.onboardingBasePath}',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('onboarding'),
        type: BeamPageType.cupertino,
        child: OnboardingPage(),
      ),
    ];

    return pages;
  }
}
