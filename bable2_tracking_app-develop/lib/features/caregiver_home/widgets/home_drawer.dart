import 'package:bable2_tracking_app/features/authentication/bloc/authentication_bloc.dart';
import 'package:bable2_tracking_app/features/home/widgets/home_user_type_text.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void navigatePage(BuildContext context, String location) {
      context.beamToNamed(location);
    }

    return AssistiveUISideMenu(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          BlocBuilder<AuthenticationBloc, AuthenticationState>(
            builder: (event, state) {
              if (state is! AuthenticationAuthenticated) {
                return const SizedBox.shrink();
              }

              final user = state.user;

              return UserAccountsDrawerHeader(
                accountName: Text(
                  user.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textScaler: TextScaler.noScaling,
                ),
                accountEmail: HomeUserTypeText(userType: user.type),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(user.name[0], style: const TextStyle(fontSize: 40, color: Colors.black)),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.auto_stories),
            title: Text(l10n.drawerOptionOnboarding),
            onTap: () => navigatePage(context, RouterRoutes.onboarding()),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: Text(l10n.drawerOptionSettings),
            onTap: () => navigatePage(context, RouterRoutes.settings()),
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: Text(l10n.drawerOptionLogout),
            onTap: () => context.read<AuthenticationBloc>().add(AuthenticationLogoutRequested()),
          ),
        ],
      ),
    );
  }
}
