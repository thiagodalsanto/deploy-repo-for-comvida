import 'package:bable2_tracking_app/features/settings/view/settings_page.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class SettingsLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.settingsBasePath}',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('settings'),
        type: BeamPageType.cupertino,
        child: SettingsPage(),
      ),
    ];

    return pages;
  }
}
