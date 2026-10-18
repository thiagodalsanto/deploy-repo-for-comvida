import 'package:bable2_tracking_app/features/login/login.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/view/sign_up_survivor_page.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/view/sign_up_survivor_page.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class LoginLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.loginBasePath}/form',
        '/${RouterRoutes.loginBasePath}/sign-up/survivor',
        '/${RouterRoutes.loginBasePath}/sign-up/caregiver',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('login'),
        type: BeamPageType.cupertino,
        child: LoginPage(),
      ),
    ];

    if (state.uri.pathSegments.contains('form')) {
      pages.add(
        const BeamPage(
          key: ValueKey('login-form'),
          type: BeamPageType.cupertino,
          child: LoginFormPage(),
        ),
      );
    } else if (state.uri.pathSegments.contains('sign-up')) {
      pages.add(
        const BeamPage(
          key: ValueKey('login-sign-up'),
          type: BeamPageType.cupertino,
          child: LoginSignUpPage(),
        ),
      );

      if (state.uri.pathSegments.contains('survivor')) {
        pages.add(
          const BeamPage(
            key: ValueKey('login-sign-up-survivor'),
            type: BeamPageType.cupertino,
            child: SignUpSurvivorPage(),
          ),
        );
      } else if (state.uri.pathSegments.contains('caregiver')) {
        pages.add(
          const BeamPage(
            key: ValueKey('login-sign-up-caregiver'),
            type: BeamPageType.cupertino,
            child: SignUpCaregiverPage(),
          ),
        );
      }
    }

    return pages;
  }
}
