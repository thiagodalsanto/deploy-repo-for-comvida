import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_tracking_app/features/authentication/bloc/authentication_bloc.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/bloc/sign_up_survivor_page_bloc.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_page_action_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/cubit/sign_up_survivor_validation_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const int signUpStepsNumber = 10;

class SignUpSurvivorPage extends StatelessWidget {
  const SignUpSurvivorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              SignUpSurvivorFormCubit(authRepository: context.read<Bable2AuthRepository>()),
        ),
        BlocProvider(create: (context) => SignUpSurvivorPageBloc(pagesSize: signUpStepsNumber)),
        BlocProvider(create: (context) => SignUpSurvivorValidationCubit()),
        BlocProvider(create: (context) => SignUpSurvivorPageActionCubit()),
      ],
      child: const SignUpSurvivorView(),
    );
  }
}

class SignUpSurvivorView extends StatelessWidget {
  const SignUpSurvivorView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final padding = MediaQuery.of(context).padding;

    final signUpSurvivorSteps = [
      const SignUpStepPrivacy(),
      const SignUpStepEmail(),
      const SignUpStepPassword(),
      const SignUpStepName(),
      const SignUpStepAgeGroup(),
      const SignUpStepGender(),
      const SignUpStepLastStroke(),
      const SignUpStepMoreThanOneStroke(),
      const SignUpStepAutonomyLevel(),
      // const SignUpStepDifficulties(),
      const SignUpStepReview(),
    ];
    assert(
      signUpSurvivorSteps.length == signUpStepsNumber,
      'signUpStepsNumber is not equal to signUpSurvivorSteps.length',
    );

    Future<bool> onWillPop() async {
      if (context.read<SignUpSurvivorPageBloc>().state.pageIndex <= 0) {
        return true;
      }

      context.read<SignUpSurvivorPageBloc>().add(SignUpSurvivorPagePreviousEvent());
      return false;
    }

    return Stack(
      children: [
        MultiBlocListener(
          listeners: [
            BlocListener<SignUpSurvivorPageBloc, SignUpSurvivorPageState>(
              listener: (context, state) {
                if (state is SignUpSurvivorPageChanged) {
                  context.read<SignUpSurvivorPageActionCubit>().setActionNext();
                }

                if (state is SignUpSurvivorPageLast) {
                  context.read<SignUpSurvivorPageActionCubit>().setActionSubmit();
                }

                if (state is SignUpSurvivorPageNoNext) {
                  context.read<SignUpSurvivorFormCubit>().submitForm();
                }
              },
            ),
            BlocListener<AuthenticationBloc, AuthenticationState>(
              listener: (context, state) {
                if (state is AuthenticationAuthenticated) {
                  context.beamToReplacementNamed(RouterRoutes.home());
                }
              },
            ),
            BlocListener<SignUpSurvivorFormCubit, SignUpSurvivorFormState>(
              listener: (context, state) {
                if (state is SignUpSurvivorFormEmailConflict) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.signUpEmailConflict),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is SignUpSurvivorFormFailed) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is SignUpSurvivorFormSuccess) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.signUpSurvivorSuccess),
                        backgroundColor: Colors.green[300],
                      ),
                    );
                }
              },
            ),
          ],
          child: WillPopScope(
            onWillPop: onWillPop,
            child: BlocBuilder<SignUpSurvivorPageBloc, SignUpSurvivorPageState>(
              buildWhen: (previous, current) => current is SignUpSurvivorPageChanged,
              builder: (context, state) {
                return Scaffold(
                  appBar: AppBar(
                    title: GestureDetector(
                      child: Text(l10n.signUpStepLabel(state.pageIndex + 1, state.pageSize)),
                    ),
                    automaticallyImplyLeading: false,
                    bottom: AppBarProgressIndicator(value: (state.pageIndex + 1) / state.pageSize),
                  ),
                  body: SafeArea(
                    child: BlocBuilder<SignUpSurvivorPageBloc, SignUpSurvivorPageState>(
                      buildWhen: (previous, current) => current is SignUpSurvivorPageChanged,
                      builder: (context, state) {
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          switchOutCurve: Curves.easeInOut,
                          child: signUpSurvivorSteps[state.pageIndex],
                        );
                      },
                    ),
                  ),
                  bottomNavigationBar: Padding(
                    padding: EdgeInsets.only(top: 8, bottom: padding.bottom + 8, left: 10, right: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AssistiveUITextButton(
                          label: l10n.labelPrevious,
                          icon: Icons.arrow_back_ios,
                          fontColor: Theme.of(context).colorScheme.primary,
                          swapIconLabel: false,
                          iconEnabled: true,
                          size: Size(90, 35),
                          onPressed: () {
                            Navigator.of(context).maybePop();
                          },
                        ),
                        // TextButton.icon(
                        //   icon: const Icon(Icons.arrow_back_ios),
                        //   label: Text(l10n.labelPrevious),
                        //   onPressed: () {
                        //     Navigator.of(context).maybePop();
                        //   },
                        // ),
                        BlocBuilder<SignUpSurvivorPageActionCubit, SignUpSurvivorPageActionState>(
                          builder: (context, actionState) {
                            return BlocBuilder<SignUpSurvivorFormCubit, SignUpSurvivorFormState>(
                              builder: (context, formState) {
                                return AssistiveUIButton(
                                  label: actionState is SignUpSurvivorPageActionNext
                                      ? l10n.labelNext
                                      : actionState is SignUpSurvivorPageActionSkip
                                      ? l10n.labelNoAnswer
                                      : l10n.labelSubmit,
                                  icon: Icons.arrow_forward_ios,
                                  fontColor: Theme.of(context).colorScheme.primary,
                                  color: Colors.white,
                                  size: Size(120, 35),
                                  swapIconLabel: true,
                                  iconEnabled: true,
                                  elevation: 1,
                                  onPressed: formState is! SignUpSurvivorFormLoading
                                      ? () {
                                          final pageState = context.read<SignUpSurvivorPageBloc>().state;
                                          if (pageState.pageIndex >= pageState.pageSize - 1) {
                                            context.read<SignUpSurvivorFormCubit>().submitForm();
                                            return;
                                          }

                                          context
                                              .read<SignUpSurvivorValidationCubit>()
                                              .requestValidation();
                                        }
                                      : null,
                                );
                                // ElevatedButtonIcon(
                                //   label: actionState is SignUpSurvivorPageActionNext
                                //       ? Text(l10n.labelNext)
                                //       : actionState is SignUpSurvivorPageActionSkip
                                //           ? Text(l10n.labelNoAnswer)
                                //           : Text(l10n.labelSubmit),
                                //   icon: const Icon(Icons.arrow_forward_ios),
                                //   swapIconLabel: true,
                                //   onPressed: formState is! SignUpSurvivorFormLoading
                                //       ? () {
                                //           context
                                //               .read<SignUpSurvivorValidationCubit>()
                                //               .requestValidation();
                                //         }
                                //       : null,
                                // );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
