import 'package:bable2_tracking_app/features/glossary/glossary.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class GlossaryLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.glossaryBasePath}',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('glossary'),
        type: BeamPageType.cupertino,
        child: GlossaryListPage(),
      ),
    ];

    return pages;
  }
}
