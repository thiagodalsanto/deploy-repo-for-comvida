import 'package:bable2_tracking_app/features/links/links_list/links_list.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class LinksLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.linksBasePath}',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('links'),
        type: BeamPageType.cupertino,
        child: LinksListPage(),
      ),
    ];

    return pages;
  }
}
