// ignore_for_file: deprecated_member_use

import 'package:bable2_tracking_app/features/onboarding/cubit/onboarding_cubit.dart';
import 'package:bable2_tracking_app/features/onboarding/widgets/widgets.dart';
import 'package:bable2_tracking_app/gen/assets.gen.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/repositories/preferences_repository.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
// import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const int onboardingStepsNumber = 3;

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingCubit(pagesSize: onboardingStepsNumber),
      child: const OnboardingView(),
    );
  }
}

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();

    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();

    super.dispose();
  }

  Future<bool> _onWillPop() async {
    if (context.read<OnboardingCubit>().currentPageIndex <= 0) return true;

    context.read<OnboardingCubit>().previousPage();
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = UILightTheme.onboarding;
    final padding = MediaQuery.of(context).padding;

    final onboardingSteps = [
      OnboardingMarkdownStepView(title: l10n.labelWelcome, markdownAsset: Assets.markdown.appPt),
      OnboardingMarkdownStepView(
        title: l10n.onboardingWhatIsAStrokeTitle,
        markdownAsset: Assets.markdown.strokePt,
        videoAsset: Assets.videos.strokePt,
        externalResourceTitle: l10n.onboardingWhatIsEssentialAboutStrokeTitle,
        externalResourceAsset: Assets.links.stroke,
      ),
      const OnboardingAccessibilitySettingsStepView(),
    ];
    assert(
      onboardingSteps.length == onboardingStepsNumber,
      'onboardingStepsNumber is not equal to onboardingSteps.length',
    );

    return BlocListener<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingPageChanged && state.updatePageView == true) {
          _pageController.animateToPage(
            context.read<OnboardingCubit>().currentPageIndex,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }

        if (state is OnboardingCompleted) {
          context.read<PreferencesRepository>().completeOnboarding();
          if (context.beamingHistory.length > 1) {
            context.beamBack();
          } else {
            context.beamToReplacementNamed(RouterRoutes.login());
          }
        }
      },
      child: WillPopScope(
        onWillPop: _onWillPop,
        child: Theme(
          data: theme,
          child: Scaffold(
            body: Stack(
              children: [
                PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    context.read<OnboardingCubit>().setPage(index);
                  },
                  children: onboardingSteps,
                ),
              ],
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.only(top: 8, bottom: padding.bottom + 8, left: 16, right: 16),
              child: BlocBuilder<OnboardingCubit, OnboardingState>(
                builder: (context, state) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (context.read<OnboardingCubit>().currentPageIndex > 0)
                        SizedBox(
                          width: 120,
                          height: 40,
                          child: TextButton.icon(
                            style: TextButton.styleFrom(
                              foregroundColor: theme.colorScheme.onBackground,
                            ),
                            onPressed: () {
                              context.read<OnboardingCubit>().previousPage();
                            },
                            icon: const Icon(Icons.arrow_back_ios),
                            label: Text(l10n.labelPrevious),
                          ),
                        )
                      else
                        const SizedBox.shrink(),
                      SizedBox(
                        width: 120,
                        height: 40,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: theme.colorScheme.primary,
                            backgroundColor: Colors.white,
                            elevation: 1,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                          onPressed: () {
                            context.read<OnboardingCubit>().nextPage();
                          },
                          icon: const Icon(Icons.arrow_forward_ios),
                          label: Text(
                            l10n.labelNext,
                            maxLines: 1,
                            softWrap: false,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
