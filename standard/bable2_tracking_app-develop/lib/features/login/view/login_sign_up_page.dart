import 'package:bable2_tracking_app/gen/assets.gen.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';

class LoginSignUpPage extends StatelessWidget {
  const LoginSignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // TODO Reimplement Dark theme
    // final logo = MediaQuery.of(context).platformBrightness == Brightness.light
    //     ? Assets.images.logo.image()
    //     : Assets.images.logoWhite.image();

    return Stack(
      children: [
        LogoScaffold(
          appLogo: Assets.images.logo.image(),
          title: l10n.authSelectUserType,
          body: Column(
            children: [
              ForwardButton(
                onPressed: () => context.beamToNamed(RouterRoutes.loginSignUpSurvivor()),
                text: l10n.authUserTypeSurvivor,
                leadingIcon: Icons.person,
                backgroundColor: const Color(0xFF005C72),
                foregroundColor: Colors.white,
              ),
              const SizedBox(height: 16),
              ForwardButton(
                onPressed: () => context.beamToNamed(RouterRoutes.loginSignUpCaregiver()),
                text: l10n.authUserTypeCaregiver,
                leadingIcon: Icons.face,
                backgroundColor: const Color(0xFF00999A),
                foregroundColor: Colors.white,
              ),
            ],
          ),
          bottomBarAlignment: MainAxisAlignment.start,
          bottomBarButtons: [
            TextButton.icon(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back_ios),
              label: Text(l10n.labelPrevious),
            ),
          ],
        ),
      ],
    );
  }
}
