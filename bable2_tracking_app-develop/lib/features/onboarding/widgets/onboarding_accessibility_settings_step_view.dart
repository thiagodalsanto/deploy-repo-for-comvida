import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:open_settings_plus/open_settings_plus.dart';

class OnboardingAccessibilitySettingsStepView extends StatelessWidget {
  const OnboardingAccessibilitySettingsStepView({super.key});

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

    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          pinned: true,
          expandedHeight: 200,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              l10n.onboardingAccessibilityTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            centerTitle: true,
          ),
        ),
      ],
      body: SafeArea(
        top: false,
        minimum: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              l10n.onboardingAccessibilityHint,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.primary,
                backgroundColor: Colors.white,
                elevation: 1,
              ),
              onPressed: openAccessibilitySettings,
              icon: const Icon(Icons.accessibility),
              label: Text(l10n.onboardingOpenSettingsLabel),
            ),
          ],
        ),
      ),
    );
  }
}
