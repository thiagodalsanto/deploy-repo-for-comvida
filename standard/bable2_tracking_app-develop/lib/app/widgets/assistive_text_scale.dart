import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:provider/provider.dart';

/// Aplica o textScaler global do preset de acessibilidade (Fine 1.0 /
/// Aphasia 1.2 / Severe 1.4) aos textos "solto" desta subárvore.
///
/// Os componentes assistivos (AssistiveUIButton, AssistiveUITextField etc.)
/// neutralizam o textScaler ambiente e se dimensionam sozinhos pelo preset,
/// portanto podem ser usados dentro deste wrapper sem escala dupla.
class AssistiveTextScale extends StatelessWidget {
  const AssistiveTextScale({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Consumer<UserComponentProvider>(
      builder: (context, provider, child) {
        final pageTextMultiplier = getPresetSizeMultiplier(
          provider,
          'pagetext',
        );

        final mediaQuery = MediaQuery.of(context);
        final deviceTextScale = mediaQuery.textScaler.scale(1.0);

        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: TextScaler.linear(deviceTextScale * pageTextMultiplier),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      child: child,
    );
  }
}
