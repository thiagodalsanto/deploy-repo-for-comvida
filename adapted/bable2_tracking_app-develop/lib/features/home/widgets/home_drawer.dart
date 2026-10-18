import 'package:bable2_tracking_app/features/authentication/bloc/authentication_bloc.dart';
import 'package:bable2_tracking_app/features/home/cubit/home_cubit.dart';
import 'package:bable2_tracking_app/features/home/enums/enums.dart';
import 'package:bable2_tracking_app/features/home/widgets/home_user_type_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = UILightTheme.main;

    void navigatePage(
      BuildContext context, {
      String? location,
      HomeTabs? homeTab,
    }) {
      if (homeTab != null) {
        context.read<HomeCubit>().navigateTab(homeTab);
      } else if (location != null) {
        context.beamToNamed(location);
      }
    }

    return Theme(
      data: theme,
      child: AssistiveUISideMenu(
        child: Column(
          children: [
            BlocBuilder<AuthenticationBloc, AuthenticationState>(
              builder: (event, state) {
                if (state is! AuthenticationAuthenticated) {
                  return const SizedBox.shrink();
                }

                final user = state.user;

                return UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.tertiaryContainer,
                  ),
                  accountName: Text(
                    user.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textScaler: TextScaler.noScaling,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.onTertiaryContainer,
                    ),
                  ),
                  accountEmail: HomeUserTypeText(
                    userType: user.type,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onTertiaryContainer,
                    ),
                  ),
                  currentAccountPictureSize: const Size.square(54),
                  currentAccountPicture: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Text(
                      user.name[0],
                      style: const TextStyle(fontSize: 24, color: Colors.black),
                    ),
                  ),
                );
              },
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ListTile(
                    leading: const Icon(Icons.groups),
                    title: Text(l10n.drawerOptionTestimonialsSurvivors),
                    onTap: () => navigatePage(
                      context,
                      location: RouterRoutes.testimonialsSurvivorsList(),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.family_restroom),
                    title: Text(l10n.drawerOptionTestimonialsCaregivers),
                    onTap: () => navigatePage(
                      context,
                      location: RouterRoutes.testimonialsCaregiversList(),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.bookmarks),
                    title: Text(l10n.drawerOptionTestimonialsFavorites),
                    onTap: () => navigatePage(
                      context,
                      location: RouterRoutes.testimonialsFavoritesList(),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.library_books),
                    title: Text(l10n.drawerOptionGlossary),
                    onTap: () => navigatePage(
                      context,
                      location: RouterRoutes.glossaryList(),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.quiz),
                    title: Text(l10n.drawerOptionCommonQuestions),
                    onTap: () =>
                        navigatePage(context, location: RouterRoutes.faqList()),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.link),
                    title: Text(l10n.drawerOptionUsefulLinks),
                    onTap: () => navigatePage(
                      context,
                      location: RouterRoutes.linksList(),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.settings),
                    title: Text(l10n.drawerOptionSettings),
                    onTap: () => navigatePage(
                      context,
                      location: RouterRoutes.settings(),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.exit_to_app),
                    title: Text(l10n.drawerOptionLogout),
                    onTap: () => context.read<AuthenticationBloc>().add(
                      AuthenticationLogoutRequested(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
