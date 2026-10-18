import 'package:bable2_tracking_app/features/privacy/view/privacy_page.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class PrivacyLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.privacyBasePath}',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('privacy'),
        type: BeamPageType.cupertino,
        child: PrivacyPage(),
      ),
    ];

    return pages;
  }
}
