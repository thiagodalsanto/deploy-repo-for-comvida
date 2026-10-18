import 'package:bable2_tracking_app/features/home/home.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class ProgressLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.progressBasePath}',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('progress'),
        type: BeamPageType.cupertino,
        child: HomePage(
          initialTab: HomeTabs.progress,
        ),
      ),
    ];

    return pages;
  }
}
