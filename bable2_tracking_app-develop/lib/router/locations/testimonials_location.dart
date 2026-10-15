import 'package:bable2_tracking_app/features/testimonials/testimonials.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class TestimonialsLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/${RouterRoutes.testimonialsBasePath}/survivors',
        '/${RouterRoutes.testimonialsBasePath}/caregivers',
        '/${RouterRoutes.testimonialsBasePath}/favorites',
        '/${RouterRoutes.testimonialsBasePath}/:testimonialId',
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = <BeamPage>[];

    if (state.uri.pathSegments.contains('survivors')) {
      pages.add(
        const BeamPage(
          key: ValueKey('testimonials-survivors'),
          type: BeamPageType.cupertino,
          child: TestimonialsListPage(category: TestimonialCategory.survivor),
        ),
      );
    } else if (state.uri.pathSegments.contains('caregivers')) {
      pages.add(
        const BeamPage(
          key: ValueKey('testimonials-caregivers'),
          type: BeamPageType.cupertino,
          child: TestimonialsListPage(category: TestimonialCategory.caregiver),
        ),
      );
    } else if (state.uri.pathSegments.contains('favorites')) {
      pages.add(
        const BeamPage(
          key: ValueKey('testimonials-favorites'),
          type: BeamPageType.cupertino,
          child: TestimonialsListPage(category: TestimonialCategory.favorites),
        ),
      );
    }

    final testimonialId = state.pathParameters['testimonialId'];
    if (testimonialId != null) {
      pages.add(
        BeamPage(
          key: ValueKey('testimonials-$testimonialId-details'),
          type: BeamPageType.cupertino,
          child: TestimonialsDetailsPage(
            testimonialId: testimonialId,
          ),
        ),
      );
    }

    return pages;
  }
}
