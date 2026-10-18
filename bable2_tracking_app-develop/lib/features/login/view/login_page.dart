// ignore_for_file: deprecated_member_use

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/app/widgets/assistive_text_scale.dart';
import 'package:bable2_tracking_app/features/authentication/bloc/authentication_bloc.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_events/reminders_events.dart';
import 'package:bable2_tracking_app/gen/assets.gen.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: BlocProvider.of<AuthenticationBloc>(context)
        ..add(AuthenticationRefreshTokensRequested()),
      child: Stack(children: [const LoginView()]),
    );
  }
}

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // TODO Reimplement Dark theme
    // final logo = MediaQuery.of(context).platformBrightness == Brightness.light
    //     ? Assets.images.logo.image()
    //     : Assets.images.logoWhite.image();

    return LogoScaffold(
      appLogo: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'ADAPTED',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Assets.images.logo.image(),
        ],
      ),
      title: l10n.labelWelcome,
      body: BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is AuthenticationAuthenticated) {
            context.beamingHistory.clear();
            if (state.user.type == UserType.survivor) {
              context.read<RemindersEventsCalendarBloc>().add(
                RemindersEventsCalendarSyncEvent(l10n: l10n),
              );

              context.beamToReplacementNamed(RouterRoutes.home());
            } else if (state.user.type == UserType.caregiver) {
              context.beamToReplacementNamed(RouterRoutes.caregiverHome());
            } else {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(l10n.authUserTypeNotSupporter),
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                );

              context.read<AuthenticationBloc>().add(
                AuthenticationLogoutRequested(),
              );

              context.beamToReplacementNamed(RouterRoutes.login());
            }
          }
        },
        builder: (context, state) {
          if (state is AuthenticationLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return AssistiveTextScale(
            child: Column(
              children: [
                AssistiveUIBigButton(
                  onPressed: () =>
                      context.beamToNamed(RouterRoutes.loginSignUp()),
                  label: l10n.authSignUp,
                  icon: Icons.arrow_forward_ios,
                  fontColor: Colors.white,
                  color: const Color(0xFF005C72),
                  elevation: 1,
                  iconEnabled: true,
                  swapIconLabel: true,
                  touchPadding: 8,
                ),
                AssistiveUIBigButton(
                  onPressed: () =>
                      context.beamToNamed(RouterRoutes.loginForm()),
                  label: l10n.authLogin,
                  icon: Icons.arrow_forward_ios,
                  fontColor: Colors.white,
                  color: const Color(0xFF51AD32),
                  elevation: 1,
                  iconEnabled: true,
                  swapIconLabel: true,
                  touchPadding: 8,
                ),
                // const SizedBox(height: 16),
                // ForwardButton(
                //   onPressed: () => context.beamToNamed(RouterRoutes.loginSignUp()),
                //   text: l10n.authSignUp,
                //   backgroundColor: const Color(0xFF005C72),
                //   foregroundColor: Colors.white,
                // ),
                // const SizedBox(height: 16),
                // ForwardButton(
                //   onPressed: () => context.beamToNamed(RouterRoutes.loginForm()),
                //   text: l10n.authLogin,
                //   backgroundColor: const Color(0xFF51AD32),
                //   foregroundColor: Colors.white,
                // ),
              ],
            ),
          );
        },
      ),
    );
  }
}
