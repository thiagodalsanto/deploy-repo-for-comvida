import 'package:bable2_tracking_app/features/settings/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:open_settings_plus/open_settings_plus.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void openAccessibilitySettings() {
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
        const OpenSettingsPlusAndroid().accessibility();
      } else if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        const OpenSettingsPlusIOS().accessibility();
      } else {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(l10n.onboardingPlatformNotSupported),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
      }
    }

    return WillPopScope(
      onWillPop: () async {
        context.beamBack();
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: Text(l10n.labelPrevious),
          ),
          centerTitle: false,
          leading: AssistiveUIIconButton(
            icon: Icons.arrow_back,
            onPressed: () => Navigator.of(context).maybePop(),
            iconColor: Theme.of(context).colorScheme.onSurface,
            color: Colors.transparent,
            size: const Size(48, 48),
            iconSize: 24,
            enableHaptic: false,
            showFeedback: false,
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              HeaderText(title: l10n.settingsTitle),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.only(
                    bottom: 16,
                    left: 16,
                    right: 16,
                  ),
                  children: [
                    SettingCard(
                      title: l10n.settingsOptionUserProfile,
                      onPressed: () =>
                          context.beamToNamed(RouterRoutes.userProfile()),
                    ),
                    const SizedBox(height: 8),
                    const Divider(),
                    const SizedBox(height: 8),
                    SettingCard(
                      title: l10n.settingsOptionAccessibility,
                      onPressed: openAccessibilitySettings,
                    ),
                    const SizedBox(height: 8),
                    const Divider(),
                    const SizedBox(height: 8),
                    SettingCard(
                      title: l10n.settingsOptionPrivacy,
                      onPressed: () =>
                          context.beamToNamed(RouterRoutes.privacyNote()),
                    ),
                    const SizedBox(height: 8),
                    SettingCard(
                      title: l10n.settingsOptionAbout,
                      onPressed: () =>
                          context.beamToNamed(RouterRoutes.about()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
