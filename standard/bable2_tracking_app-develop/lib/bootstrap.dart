import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:bable2_tracking_app/app/analytics/posthog_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:timeago_flutter/timeago_flutter.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    log('onBlocCreate(${bloc.runtimeType})');
  }

  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    log('onBlocEvent(${bloc.runtimeType}, $event)');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onBlocChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onTransition(Bloc<dynamic, dynamic> bloc, Transition<dynamic, dynamic> transition) {
    super.onTransition(bloc, transition);
    log('onBlocTransition(${bloc.runtimeType}, $transition)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onBlocError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    super.onClose(bloc);
    log('onBlocClose(${bloc.runtimeType})');
  }
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      // PostHog project token. Pass it at build time, for example:
      //   flutter build web --dart-define=POSTHOG_PROJECT_TOKEN=phc_xxx
      // The deploy workflow reads it from the POSTHOG_PROJECT_TOKEN secret.
      // Without a token PostHog stays off and the app runs normally.
      const postHogProjectToken = String.fromEnvironment('POSTHOG_PROJECT_TOKEN');
      if (postHogProjectToken.isNotEmpty) {
        final postHogConfig = PostHogConfig(postHogProjectToken)
          ..host = 'https://eu.i.posthog.com'
          ..captureApplicationLifecycleEvents = true
          ..debug = true
          ..beforeSend = [
            (event) {
              event.properties = {...?event.properties, 'app_version': PostHogAnalytics.appVersion};
              return event;
            },
          ]
          ..logsConfig.beforeSend = [
            (record) {
              record.attributes = {...?record.attributes, 'app_version': PostHogAnalytics.appVersion};
              return record;
            },
          ];
        await Posthog().setup(postHogConfig);
        try {
          await Posthog().register('app_version', PostHogAnalytics.appVersion);
        } catch (error, stackTrace) {
          log('PostHog app version registration failed: $error', stackTrace: stackTrace);
        }
      }

      if (kDebugMode && const bool.fromEnvironment('POSTHOG_INTEGRATION_TEST')) {
        await Posthog().capture(
          eventName: 'posthog_integration_test',
          properties: const {'source': 'manual_debug_test'},
        );
        await Posthog().logger.info('posthog integration test log', const {
          'source': 'manual_debug_test',
        });
        await Posthog().flush();
      }

      debugPaintSizeEnabled = false;

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.dumpErrorToConsole(details);

        final message = details.exceptionAsString();

        if (message.contains('overflow')) {
          throw FlutterError(message);
        }
      };

      Bloc.observer = const AppBlocObserver();

      // Setup timeago library locales
      setLocaleMessages('pt', PtBrMessages());

      runApp(
        ChangeNotifierProvider(
          create: (context) => UserComponentProvider(),
          child: await builder(),
        ),
      );
    },
    (error, stackTrace) {
      log(error.toString(), stackTrace: stackTrace);
    },
  );
}
