import 'package:bable2_tracking_app/app/widgets/assistive_text_scale.dart';
import 'package:bable2_tracking_app/gen/assets.gen.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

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
        AssistiveTextScale(
          child: LogoScaffold(
            appLogo: Assets.images.logo.image(),
            title: l10n.authSelectUserType,
            body: Column(
              children: [
                AssistiveUIBigButton(
                  onPressed: () =>
                      context.beamToNamed(RouterRoutes.loginSignUpSurvivor()),
                  label: l10n.authUserTypeSurvivor,
                  icon: Icons.person,
                  fontColor: Colors.white,
                  color: const Color(0xFF005C72),
                  elevation: 1,
                  iconEnabled: true,
                  swapIconLabel: true,
                  touchPadding: 8,
                ),
                AssistiveUIBigButton(
                  onPressed: () =>
                      context.beamToNamed(RouterRoutes.loginSignUpCaregiver()),
                  label: l10n.authUserTypeCaregiver,
                  icon: Icons.face,
                  fontColor: Colors.white,
                  color: const Color(0xFF00999A),
                  elevation: 1,
                  iconEnabled: true,
                  swapIconLabel: true,
                  touchPadding: 8,
                ),
                // ForwardButton(
                //   onPressed: () => context.beamToNamed(RouterRoutes.loginSignUpSurvivor()),
                //   text: l10n.authUserTypeSurvivor,
                //   leadingIcon: Icons.person,
                //   backgroundColor: const Color(0xFF005C72),
                //   foregroundColor: Colors.white,
                // ),
                // const SizedBox(height: 16),
                // ForwardButton(
                //   onPressed: () => context.beamToNamed(RouterRoutes.loginSignUpCaregiver()),
                //   text: l10n.authUserTypeCaregiver,
                //   leadingIcon: Icons.face,
                //   backgroundColor: const Color(0xFF00999A),
                //   foregroundColor: Colors.white,
                // ),
              ],
            ),
            bottomBarAlignment: MainAxisAlignment.start,
            bottomBarButtons: [
              AssistiveUITextButton(
                label: l10n.labelPrevious,
                icon: Icons.arrow_back_ios,
                fontColor: Theme.of(context).colorScheme.primary,
                size: Size(100, 40),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              // TextButton.icon(
              //   onPressed: () => Navigator.of(context).maybePop(),
              //   icon: const Icon(Icons.arrow_back_ios),
              //   label: Text(l10n.labelPrevious),
              //            ),
            ],
          ),
        ),
      ],
    );
  }
}
