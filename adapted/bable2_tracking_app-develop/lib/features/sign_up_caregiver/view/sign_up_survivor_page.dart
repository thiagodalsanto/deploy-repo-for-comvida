import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_tracking_app/features/authentication/bloc/authentication_bloc.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/bloc/sign_up_caregiver_page_bloc.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_form_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_page_action_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/cubit/sign_up_caregiver_validation_cubit.dart';
import 'package:bable2_tracking_app/features/sign_up_caregiver/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const int signUpStepsNumber = 5;

class SignUpCaregiverPage extends StatelessWidget {
  const SignUpCaregiverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              SignUpCaregiverFormCubit(authRepository: context.read<Bable2AuthRepository>()),
        ),
        BlocProvider(create: (context) => SignUpCaregiverPageBloc(pagesSize: signUpStepsNumber)),
        BlocProvider(create: (context) => SignUpCaregiverValidationCubit()),
        BlocProvider(create: (context) => SignUpCaregiverPageActionCubit()),
      ],
      child: const SignUpCaregiverView(),
    );
  }
}

class SignUpCaregiverView extends StatelessWidget {
  const SignUpCaregiverView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final padding = MediaQuery.of(context).padding;

    final signUpCaregiverSteps = [
      const SignUpStepPrivacy(),
      const SignUpStepEmail(),
      const SignUpStepPassword(),
      const SignUpStepName(),
      const SignUpStepReview(),
    ];
    assert(
      signUpCaregiverSteps.length == signUpStepsNumber,
      'signUpStepsNumber is not equal to signUpCaregiverSteps.length',
    );

    Future<bool> onWillPop() async {
      if (context.read<SignUpCaregiverPageBloc>().state.pageIndex <= 0) {
        return true;
      }

      context.read<SignUpCaregiverPageBloc>().add(SignUpCaregiverPagePreviousEvent());
      return false;
    }

    return Stack(
      children: [
        MultiBlocListener(
          listeners: [
            BlocListener<SignUpCaregiverPageBloc, SignUpCaregiverPageState>(
              listener: (context, state) {
                if (state is SignUpCaregiverPageChanged) {
                  context.read<SignUpCaregiverPageActionCubit>().setActionNext();
                }

                if (state is SignUpCaregiverPageLast) {
                  context.read<SignUpCaregiverPageActionCubit>().setActionSubmit();
                }

                if (state is SignUpCaregiverPageNoNext) {
                  context.read<SignUpCaregiverFormCubit>().submitForm();
                }
              },
            ),
            BlocListener<AuthenticationBloc, AuthenticationState>(
              listener: (context, state) {
                if (state is AuthenticationAuthenticated) {
                  context.beamToReplacementNamed(RouterRoutes.caregiverHome());
                }
              },
            ),
            BlocListener<SignUpCaregiverFormCubit, SignUpCaregiverFormState>(
              listener: (context, state) {
                if (state is SignUpCaregiverFormEmailConflict) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.signUpEmailConflict),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is SignUpCaregiverFormFailed) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is SignUpCaregiverFormSuccess) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.signUpCaregiverSuccess),
                        backgroundColor: Colors.green[300],
                      ),
                    );
                }
              },
            ),
          ],
          child: WillPopScope(
            onWillPop: onWillPop,
            child: BlocBuilder<SignUpCaregiverPageBloc, SignUpCaregiverPageState>(
              buildWhen: (previous, current) => current is SignUpCaregiverPageChanged,
              builder: (context, state) {
                return Scaffold(
                  appBar: AppBar(
                    title: Text(l10n.signUpStepLabel(state.pageIndex + 1, state.pageSize)),
                    automaticallyImplyLeading: false,
                    bottom: AppBarProgressIndicator(value: (state.pageIndex + 1) / state.pageSize),
                  ),
                  body: SafeArea(
                    child: BlocBuilder<SignUpCaregiverPageBloc, SignUpCaregiverPageState>(
                      buildWhen: (previous, current) => current is SignUpCaregiverPageChanged,
                      builder: (context, state) {
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          switchOutCurve: Curves.easeInOut,
                          child: signUpCaregiverSteps[state.pageIndex],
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
                        BlocBuilder<SignUpCaregiverPageActionCubit, SignUpCaregiverPageActionState>(
                          builder: (context, actionState) {
                            return BlocBuilder<SignUpCaregiverFormCubit, SignUpCaregiverFormState>(
                              builder: (context, formState) {
                                return AssistiveUIButton(
                                  label: actionState is SignUpCaregiverPageActionNext
                                      ? l10n.labelNext
                                      : actionState is SignUpCaregiverPageActionSkip
                                      ? l10n.labelNoAnswer
                                      : l10n.labelSubmit,
                                  icon: Icons.arrow_forward_ios,
                                  fontColor: Theme.of(context).colorScheme.primary,
                                  color: Colors.white,
                                  size: Size(120, 35),
                                  swapIconLabel: true,
                                  iconEnabled: true,
                                  elevation: 1,
                                  onPressed: formState is! SignUpCaregiverFormLoading
                                      ? () {
                                          context
                                              .read<SignUpCaregiverValidationCubit>()
                                              .requestValidation();
                                        }
                                      : null,
                                );
                                // ElevatedButtonIcon(
                                //   label: actionState is SignUpCaregiverPageActionNext
                                //       ? Text(l10n.labelNext)
                                //       : actionState is SignUpCaregiverPageActionSkip
                                //       ? Text(l10n.labelNoAnswer)
                                //       : Text(l10n.labelSubmit),
                                //   icon: const Icon(Icons.arrow_forward_ios),
                                //   swapIconLabel: true,
                                //   onPressed: formState is! SignUpCaregiverFormLoading
                                //       ? () {
                                //           context.read<SignUpCaregiverValidationCubit>().requestValidation();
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
