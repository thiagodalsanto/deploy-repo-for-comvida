import 'package:bable2_tracking_app/features/caregiver_home/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class CaregiverHomePage extends StatelessWidget {
  const CaregiverHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void navigatePage(BuildContext context, String location) {
      context.beamToNamed(location);
    }

    return Stack(
      children: [
        Scaffold(
          appBar: const HomeAppBar(),
          drawer: const HomeDrawer(),
          body: SafeArea(
            child: Column(
              children: [
                HeaderText(title: l10n.caregiverTitle),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.caregiverOptionTestimonials,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        OptionCard(
                          icon: Icons.groups,
                          title: l10n.caregiverOptionSurvivors,
                          onPressed: () => navigatePage(
                            context,
                            RouterRoutes.testimonialsSurvivorsList(),
                          ),
                        ),
                        OptionCard(
                          icon: Icons.family_restroom,
                          title: l10n.caregiverOptionCaregivers,
                          onPressed: () => navigatePage(
                            context,
                            RouterRoutes.testimonialsCaregiversList(),
                          ),
                        ),
                        OptionCard(
                          icon: Icons.bookmarks,
                          title: l10n.caregiverOptionFavorites,
                          onPressed: () => navigatePage(
                            context,
                            RouterRoutes.testimonialsFavoritesList(),
                          ),
                        ),
                        const Divider(height: 32),
                        Text(
                          l10n.caregiverOptionInformation,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        OptionCard(
                          icon: Icons.library_books,
                          title: l10n.caregiverOptionGlossary,
                          onPressed: () => navigatePage(
                            context,
                            RouterRoutes.glossaryList(),
                          ),
                        ),
                        OptionCard(
                          icon: Icons.quiz,
                          title: l10n.caregiverOptionCommonQuestions,
                          onPressed: () =>
                              navigatePage(context, RouterRoutes.faqList()),
                        ),
                        OptionCard(
                          icon: Icons.link,
                          title: l10n.caregiverOptionUsefulLinks,
                          onPressed: () =>
                              navigatePage(context, RouterRoutes.linksList()),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
