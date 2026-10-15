import 'package:bable2_tracking_app/features/connectivity/bloc/connectivity_bloc.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

class ConnectivityListener {
  static void handleChange(BuildContext context, ConnectivityState state) {
    if (state is ConnectivityOffline) {
      ScaffoldMessenger.of(context)
        ..hideCurrentMaterialBanner()
        ..showMaterialBanner(_connectivityBanner(context));
    } else {
      ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
    }
  }

  static MaterialBanner _connectivityBanner(BuildContext context) {
    final l10n = context.l10n;

    return MaterialBanner(
      content: Text(l10n.appOfflineModeInfo),
      backgroundColor: Theme.of(context).colorScheme.errorContainer,
      actions: [
        AssistiveUITextButton(
          onPressed: () =>
              ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
          label: l10n.labelDismiss,
          fontColor: Theme.of(context).colorScheme.onErrorContainer,
          size: const Size(120, 48),
          showFeedback: false,
        ),
      ],
    );
  }
}
