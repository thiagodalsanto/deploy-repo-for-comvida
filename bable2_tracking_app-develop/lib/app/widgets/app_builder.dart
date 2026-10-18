import 'dart:async';
import 'dart:io';

import 'package:bable2_tracking_app/app/analytics/posthog_analytics.dart';
import 'package:bable2_tracking_app/app/analytics/posthog_interaction_tracker.dart';
import 'package:bable2_tracking_app/app/widgets/web_mobile_frame.dart';
import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_rest_data_api/bable2_rest_data_api.dart';
import 'package:bable2_tracking_app/features/authentication/authentication.dart';
import 'package:bable2_tracking_app/features/connectivity/connectivity.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_events/bloc/reminders_events_calendar_bloc.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/repositories/environment_repository.dart';
import 'package:bable2_tracking_app/repositories/preferences_repository.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:beamer/beamer.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppBuilder extends StatefulWidget {
  const AppBuilder({
    required this.routerDelegate,
    required this.environmentRepository,
    super.key,
    this.child,
  });

  final BeamerDelegate routerDelegate;
  final EnvironmentRepository environmentRepository;
  final Widget? child;

  @override
  State<AppBuilder> createState() => _AppBuilderState();
}

class _AppBuilderState extends State<AppBuilder> {
  final dioBaseOptions = BaseOptions(
    connectTimeout: const Duration(seconds: 30),
  );

  late final String apiEndpoint;
  late final String apiAuthEndpoint;

  late final Dio bable2Dio;
  late final Dio jwtAuthDio;
  late final SharedPreferences sharedPreferences;
  late final Bable2AuthRepository jwtAuthRepository;

  bool bootedUp = false;

  @override
  void initState() {
    super.initState();
    widget.routerDelegate.addListener(_onRouteChanged);

    apiEndpoint =
        '${widget.environmentRepository.apiUrl}/${widget.environmentRepository.apiVersion}';
    apiAuthEndpoint = '$apiEndpoint/auth';

    bable2Dio = Dio(dioBaseOptions);
    jwtAuthDio = Dio(dioBaseOptions);

    jwtAuthRepository = Bable2AuthRepository(
      bable2AuthApi: Bable2AuthApi(jwtAuthDio, baseUrl: apiAuthEndpoint),
    );

    bootUp();
  }

  @override
  void dispose() {
    widget.routerDelegate.removeListener(_onRouteChanged);
    super.dispose();
  }

  Future<void> bootUp() async {
    if (!kIsWeb) {
      // Trust the issuing CA because the server response omits this intermediate.
      final issuerCertificate = await rootBundle.load(
        'assets/certificates/harica-geant-tls-r1.pem',
      );
      final issuerCertificateBytes = issuerCertificate.buffer.asUint8List(
        issuerCertificate.offsetInBytes,
        issuerCertificate.lengthInBytes,
      );

      bable2Dio.httpClientAdapter = _createIoAdapter(issuerCertificateBytes);
      jwtAuthDio.httpClientAdapter = _createIoAdapter(issuerCertificateBytes);
    }

    sharedPreferences = await SharedPreferences.getInstance();

    await jwtAuthRepository.init();

    setState(() {
      bootedUp = true;
    });
    _onRouteChanged();
  }

  void _onRouteChanged() {
    if (!bootedUp) return;

    final beamState =
        widget.routerDelegate.currentBeamLocation.state as BeamState;
    PostHogAnalytics.screenChanged(beamState.uri.path).catchError((
      Object error,
      StackTrace stackTrace,
    ) {
      PostHogAnalytics.logTrackingError('screen capture', error, stackTrace);
    });
  }

  void _trackAuthentication(AuthenticationState state) {
    final Future<void> operation;
    if (state is AuthenticationAuthenticated) {
      // Eventos do PostHog só passam a ser capturados já autenticado.
      PostHogAnalytics.setAuthenticated(true);
      operation = PostHogAnalytics.identifyUser(state.user);
    } else if (state is AuthenticationUnauthenticated) {
      // Desliga a captura imediatamente: telas públicas (login, criação de
      // conta, sessão expirada) não devem gerar eventos.
      PostHogAnalytics.setAuthenticated(false);
      operation = PostHogAnalytics.resetUser();
    } else {
      return;
    }

    operation.catchError((Object error, StackTrace stackTrace) {
      PostHogAnalytics.logTrackingError(
        'user identification',
        error,
        stackTrace,
      );
    });
  }

  IOHttpClientAdapter _createIoAdapter(Uint8List issuerCertificate) {
    return IOHttpClientAdapter(
      createHttpClient: () {
        final securityContext = SecurityContext(withTrustedRoots: true)
          ..setTrustedCertificatesBytes(issuerCertificate);
        return HttpClient(context: securityContext);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentPath =
        (widget.routerDelegate.currentBeamLocation.state as BeamState).uri.path;
    final isOnboarding = currentPath == RouterRoutes.onboarding();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => widget.environmentRepository),
        RepositoryProvider<Dio>.value(value: bable2Dio),
        RepositoryProvider(
          create: (context) =>
              PreferencesRepository(sharedPreferences: sharedPreferences),
        ),
        RepositoryProvider.value(value: jwtAuthRepository),
        RepositoryProvider(
          create: (context) => Bable2Repository(
            progressOverviewApi: RestProgressOverviewApi(
              bable2Dio,
              baseUrl: apiEndpoint,
            ),
            diaryEntriesApi: RestDiaryEntriesApi(
              bable2Dio,
              baseUrl: apiEndpoint,
            ),
            goalsApi: RestGoalsApi(bable2Dio, baseUrl: apiEndpoint),
            remindersApi: RestRemindersApi(bable2Dio, baseUrl: apiEndpoint),
            usersApi: RestUsersApi(bable2Dio, baseUrl: apiEndpoint),
            glossaryApi: RestGlossaryApi(bable2Dio, baseUrl: apiEndpoint),
            faqApi: RestFaqApi(bable2Dio, baseUrl: apiEndpoint),
            testimonialsApi: RestTestimonialsApi(
              bable2Dio,
              baseUrl: apiEndpoint,
            ),
            linksApi: RestLinksApi(bable2Dio, baseUrl: apiEndpoint),
          ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                ConnectivityBloc()..add(ConnectivityCheckRequested()),
          ),
          BlocProvider(
            create: (context) => AuthenticationBloc(
              jwtAuthRepository: context.read<Bable2AuthRepository>(),
              bable2Dio: bable2Dio,
              bable2Repository: context.read<Bable2Repository>(),
            ),
          ),
          BlocProvider(
            create: (context) => RemindersEventsCalendarBloc(
              bable2Repository: context.read<Bable2Repository>(),
            ),
          ),
        ],
        child: MultiBlocListener(
          listeners: [
            const BlocListener<ConnectivityBloc, ConnectivityState>(
              listener: ConnectivityListener.handleChange,
            ),
            BlocListener<AuthenticationBloc, AuthenticationState>(
              listener: (context, state) {
                _trackAuthentication(state);

                if (state is AuthenticationUnauthenticated) {
                  final currentBeamState =
                      widget.routerDelegate.currentBeamLocation.state
                          as BeamState;
                  if (currentBeamState.uri.pathSegments.contains(
                    RouterRoutes.loginBasePath,
                  )) {
                    return;
                  }

                  widget.routerDelegate.beamToReplacementNamed(
                    RouterRoutes.login(),
                  );
                }

                if (state is AuthenticationExpired) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.authExpired),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }
              },
            ),
            BlocListener<
              RemindersEventsCalendarBloc,
              RemindersEventsCalendarState
            >(
              listenWhen: (previous, current) =>
                  current is RemindersEventsCalendarNoPermissions ||
                  current is RemindersEventsCalendarSyncPartiallyFailed ||
                  current is RemindersEventsCalendarSyncFailed,
              listener: (context, state) {
                var errorMessage = 'Reminders event calendar sync failed!';

                if (state is RemindersEventsCalendarNoPermissions) {
                  errorMessage = l10n.remindersEventCalendarSyncNoPermission;
                }
                if (state is RemindersEventsCalendarSyncPartiallyFailed) {
                  errorMessage = l10n.remindersEventCalendarSyncPartiallyFailed;
                }
                if (state is RemindersEventsCalendarSyncFailed) {
                  errorMessage = l10n.remindersEventCalendarSyncFailed;
                }

                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(errorMessage),
                      backgroundColor: Theme.of(context).colorScheme.error,
                    ),
                  );
              },
            ),
          ],
          child: WebMobileFrame(
            child: bootedUp == true
                ? PostHogInteractionTracker(
                    child: Stack(
                      children: [
                        widget.child ?? Container(),
                        if (!isOnboarding)
                          FloatingAssistiveButton(
                            enabled: true,
                            initialPosition: const Offset(20, 200),
                            color: Colors.blue,
                            size: 72,
                            navigatorKey: widget.routerDelegate.navigatorKey,
                            child: const Icon(
                              Icons.touch_app,
                              color: Colors.white,
                            ),
                          ),
                      ],
                    ),
                  )
                : const Scaffold(
                    body: SafeArea(
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
