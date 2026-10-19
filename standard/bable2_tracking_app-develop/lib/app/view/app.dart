import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_tracking_app/app/widgets/app_builder.dart';
import 'package:bable2_tracking_app/features/authentication/bloc/authentication_bloc.dart';
import 'package:bable2_tracking_app/l10n/arb/app_localizations.dart';
import 'package:bable2_tracking_app/repositories/repositories.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/gestures.dart';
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
      // O onboarding não condiciona mais a navegação: o app inicia na tela de
      // seleção (criar conta/entrada) e o onboarding não é mais acessível
      // (sem botão no drawer; rota mantida apenas para fallback do guard).
      BeamGuard(
        pathPatterns: [
          '/${RouterRoutes.onboardingBasePath}*',
          '/${RouterRoutes.loginBasePath}*',
          '/${RouterRoutes.privacyBasePath}*',
        ],
        guardNonMatching: true,
        check: (context, location) {
          if (!context.mounted) return true;
          return context.read<AuthenticationBloc>().state.status ==
              AuthStatus.authenticated;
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
      // Flutter web não rola com clique-arrasto do mouse por padrão (apenas
      // roda/trackpad wheel): inclui mouse e stylus nos dragDevices para
      // permitir arrastar listas/telas como no emulador.
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {
          PointerDeviceKind.touch,
          PointerDeviceKind.mouse,
          PointerDeviceKind.stylus,
          PointerDeviceKind.invertedStylus,
          PointerDeviceKind.trackpad,
        },
      ),
      // TODO Reimplement Dark theme
      // darkTheme: UIDarkTheme.main,
      localizationsDelegates: const [
        ...AppLocalizations.localizationsDelegates,
        FormBuilderLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerDelegate: _routerDelegate,
      routeInformationParser: BeamerParser(),
      backButtonDispatcher: BeamerBackButtonDispatcher(
        delegate: _routerDelegate,
      ),
      builder: (context, child) => AppBuilder(
        routerDelegate: _routerDelegate,
        environmentRepository: environmentRepository,
        child: child,
      ),
    );
  }
}
