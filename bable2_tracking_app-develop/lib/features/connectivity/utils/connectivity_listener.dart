import 'package:bable2_tracking_app/features/connectivity/bloc/connectivity_bloc.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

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
        TextButton(onPressed: () =>
              ScaffoldMessenger.of(context).hideCurrentMaterialBanner(), child: Text(l10n.labelDismiss)),
      ],
    );
  }
}
