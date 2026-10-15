import 'package:bable2_tracking_app/features/faq/faq.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class FaqLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.faqBasePath}/:faqId',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('faq'),
        type: BeamPageType.cupertino,
        child: FaqListPage(),
      ),
    ];

    final faqId = state.pathParameters['faqId'];
    if (faqId != null) {
      pages.add(
        BeamPage(
          key: ValueKey('faq-$faqId-details'),
          type: BeamPageType.cupertino,
          child: FaqDetailsPage(
            faqId: faqId,
          ),
        ),
      );
    }

    return pages;
  }
}
