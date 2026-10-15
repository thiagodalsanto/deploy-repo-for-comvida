import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_tracking_app/app/widgets/app_builder.dart';
import 'package:bable2_tracking_app/features/authentication/bloc/authentication_bloc.dart';
import 'package:bable2_tracking_app/l10n/arb/app_localizations.dart';
import 'package:bable2_tracking_app/repositories/repositories.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_builder_validators/localization/l10n.dart';

class App extends StatelessWidget {
  App({required this.environmentRepository, super.key});

  final EnvironmentRepository environmentRepository;

  final _routerDelegate = BeamerDelegate(
    initialPath: RouterRoutes.login(),
    locationBuilder: RouterLocations.builder.call,
    guards: [
      BeamGuard(
        pathPatterns: ['/${RouterRoutes.onboardingBasePath}*'],
        guardNonMatching: true,
        check: (context, location) {
          if (!context.mounted) return true;
          return context.read<PreferencesRepository>().onboardingCompleted;
        },
        beamToNamed: (origin, target) => RouterRoutes.onboarding(),
      ),
      BeamGuard(
        pathPatterns: [
          '/${RouterRoutes.onboardingBasePath}*',
          '/${RouterRoutes.loginBasePath}*',
          '/${RouterRoutes.privacyBasePath}*',
        ],
        guardNonMatching: true,
        check: (context, location) {
          if (!context.mounted) return true;
          return context.read<AuthenticationBloc>().state.status == AuthStatus.authenticated;
        },
        beamToNamed: (origin, target) => RouterRoutes.login(),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      debugShowMaterialGrid: false,
      theme: UILightTheme.main,
      // TODO Reimplement Dark theme
      // darkTheme: UIDarkTheme.main,
      localizationsDelegates: const [
        ...AppLocalizations.localizationsDelegates,
        FormBuilderLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerDelegate: _routerDelegate,
      routeInformationParser: BeamerParser(),
      backButtonDispatcher: BeamerBackButtonDispatcher(delegate: _routerDelegate),
      builder: (context, child) => AppBuilder(
        routerDelegate: _routerDelegate,
        environmentRepository: environmentRepository,
        child: child,
      ),
    );
  }
}
