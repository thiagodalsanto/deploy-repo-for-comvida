import 'dart:developer';

import 'package:bable2_tracking_app/features/authentication/models/auth_user.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

class PostHogAnalytics {
  PostHogAnalytics._();

  static const appVersion = 'no_adaption';

  static String _currentScreen = 'unknown';
  static String _currentScreenPath = '/unknown';

  /// Gate de captura: eventos só são enviados quando o usuário está
  /// autenticado e dentro do app — nada é capturado em login, criação de
  /// conta, onboarding ou sessão expirada (tela pública).
  static bool _isAuthenticated = false;

  static String get currentScreen => _currentScreen;

  /// Chamado pelo AppBuilder quando o estado de autenticação muda.
  static void setAuthenticated(bool value) {
    _isAuthenticated = value;
    if (!value) {
      _currentScreen = 'unknown';
      _currentScreenPath = '/unknown';
    }
  }

  static bool get isTrackingEnabled => _isAuthenticated;
  static String get currentScreenPath => _currentScreenPath;

  static Future<void> identifyUser(AuthUser user) {
    // A tag de reconhecimento da sessão no PostHog é o email: o distinct_id
    // passa a ser o email do usuário (nome e tipo ficam como propriedades).
    return Posthog().identify(
      userId: user.email,
      userProperties: {
        'email': user.email,
        'name': user.name,
        'user_type': user.type.name,
      },
    );
  }

  static Future<void> resetUser() => Posthog().reset();

  static Future<void> screenChanged(String path) async {
    final screenPath = _normalizeScreenPath(path);
    final isPublicScreen = _isPublicPath(screenPath);
    if (screenPath == _currentScreenPath) return;

    final screenName = _screenNameForPath(screenPath);
    _currentScreen = screenName;
    _currentScreenPath = screenPath;

    // Telas públicas (login/criação de conta/onboarding) e sessão ainda não
    // autenticada: rastreia a tela corrente para contexto interno, mas não
    // envia evento nenhum.
    if (isPublicScreen || !isTrackingEnabled) return;

    await Posthog().capture(
      eventName: 'ui_screen_viewed',
      properties: {'screen_name': screenName, 'screen_path': screenPath},
    );
  }

  /// Rotas públicas em que a captura fica desativada mesmo com o usuário
  /// autenticado (onboarding é opcional pós-login pelo drawer).
  static bool _isPublicPath(String screenPath) {
    if (screenPath == '/login' || screenPath.startsWith('/login/')) return true;
    return screenPath == '/onboarding' || screenPath.startsWith('/onboarding/');
  }

  static Future<void> recordTap({
    required bool isInteractive,
    required String screenName,
    required String screenPath,
    required String? targetLabel,
    required String? targetRole,
    required String? targetIdentifier,
    required double x,
    required double y,
  }) {
    if (!isTrackingEnabled || _isPublicPath(screenPath)) {
      return Future.value();
    }

    final targetName =
        targetLabel ??
        (isInteractive ? 'Controle sem rótulo' : 'Toque fora de controle');
    final properties = <String, Object>{
      'screen_name': screenName,
      'screen_path': screenPath,
      'interaction_type': isInteractive ? 'click' : 'missclick',
      'target_name': targetName,
      'action_name': '$screenName - $targetName',
      'x': x.round(),
      'y': y.round(),
    };

    if (targetLabel != null && targetLabel.isNotEmpty) {
      properties['target_label'] = targetLabel;
    }
    if (targetRole != null && targetRole.isNotEmpty) {
      properties['target_role'] = targetRole;
    }
    if (targetIdentifier != null && targetIdentifier.isNotEmpty) {
      properties['target_identifier'] = targetIdentifier;
    }

    return Posthog().capture(
      eventName: isInteractive ? 'ui_click' : 'ui_missclick',
      properties: properties,
    );
  }

  static String _normalizeScreenPath(String path) {
    final segments = Uri.tryParse(path)?.pathSegments ?? const <String>[];
    final normalizedSegments = segments.map((segment) {
      if (RegExp(r'^\d+$').hasMatch(segment) ||
          RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(segment)) {
        return ':id';
      }
      return segment;
    });

    return '/${normalizedSegments.join('/')}';
  }

  static String _screenNameForPath(String path) {
    final segments = Uri.parse(path).pathSegments;
    if (segments.isEmpty) return 'Início';

    switch (segments.first) {
      case 'progress':
        return 'Progresso';
      case 'goals':
        if (segments.length == 1) return 'Metas';
        if (segments[1] == 'create') return 'Criar meta';
        if (segments.length == 2) return 'Detalhes da meta';
        if (segments[2] == 'edit') return 'Editar meta';
        if (segments[2] == 'motivations') {
          if (segments.length == 3) return 'Motivações da meta';
          if (segments[3] == 'create') return 'Criar motivação';
          if (segments.length == 4) return 'Detalhes da motivação';
          return 'Editar motivação';
        }
        if (segments[2] == 'steps') {
          if (segments.length == 3) return 'Etapas da meta';
          if (segments[3] == 'create') return 'Criar etapa';
          if (segments.length == 4) return 'Detalhes da etapa';
          return 'Editar etapa';
        }
        return 'Meta';
      case 'diary':
        if (segments.length == 1) return 'Diário';
        if (segments[1] == 'create') return 'Criar registro do diário';
        if (segments.last == 'edit') return 'Editar registro do diário';
        return 'Detalhes do diário';
      case 'reminders':
        if (segments.length == 1) return 'Lembretes';
        if (segments[1] == 'create') return 'Criar lembrete';
        if (segments.last == 'edit') return 'Editar lembrete';
        return 'Detalhes do lembrete';
      case 'testimonials':
        if (segments.length == 1) return 'Testemunhos';
        if (segments[1] == 'survivors') return 'Testemunhos de sobreviventes';
        if (segments[1] == 'caregivers') return 'Testemunhos de cuidadores';
        if (segments[1] == 'favorites') return 'Testemunhos favoritos';
        return 'Detalhes do testemunho';
      case 'caregiver-home':
        return 'Início do cuidador';
      case 'login':
        if (segments.length == 1) return 'Entrada';
        if (segments.length >= 3) {
          return segments[2] == 'caregiver'
              ? 'Criar conta cuidador'
              : 'Criar conta sobrevivente';
        }
        if (segments[1] == 'form') return 'Formulário de entrada';
        if (segments[1] == 'sign-up') return 'Criar conta';
        return 'Entrada';
      case 'onboarding':
        return 'Apresentação inicial';
      case 'glossary':
        return 'Glossário';
      case 'faq':
        return segments.length == 1
            ? 'Perguntas frequentes'
            : 'Detalhes da pergunta';
      case 'links':
        return 'Links';
      case 'user-profile':
        return 'Perfil';
      case 'privacy':
        return 'Privacidade';
      case 'settings':
        return 'Configurações';
      case 'about':
        return 'Sobre';
      default:
        return path;
    }
  }

  static void logTrackingError(
    String operation,
    Object error,
    StackTrace stackTrace,
  ) {
    log('PostHog $operation failed: $error', stackTrace: stackTrace);
  }
}
