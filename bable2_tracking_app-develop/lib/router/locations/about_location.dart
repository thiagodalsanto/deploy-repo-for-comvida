import 'package:bable2_tracking_app/features/about/view/about_page.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class AboutLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.aboutBasePath}',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('about'),
        type: BeamPageType.cupertino,
        child: AboutPage(),
      ),
    ];

    return pages;
  }
}
