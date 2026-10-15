import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/user_profile/cubit/user_profile_cubit.dart';
import 'package:bable2_tracking_app/features/user_profile/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserProfileCubit(
        bable2Repository: context.read<Bable2Repository>(),
      )..fetchData(),
      child: const UserProfileView(),
    );
  }
}

class UserProfileView extends StatefulWidget {
  const UserProfileView({super.key});

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView> {
  late bool _autoValidate;
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();

    _autoValidate = false;
  }

  void onSubmit() {
    if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
      setState(() {
        _autoValidate = true;
      });
      return;
    }

    context.read<UserProfileCubit>().submitForm();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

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
        floatingActionButton: BlocBuilder<UserProfileCubit, UserProfileState>(
          buildWhen: (previous, current) =>
              previous is UserProfileSubmitting ||
              current is UserProfileSubmitting ||
              current is UserProfileReady,
          builder: (context, state) {
            if (state is UserProfileSubmitting) {
              return FloatingActionButton(
                onPressed: null,
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              );
            }

            return AssistiveUIButton(
              onPressed: onSubmit,
              label: l10n.labelSave,
              icon: Icons.save,
              size: const Size(160, 56),
              color: Theme.of(context).colorScheme.primaryContainer,
              fontColor: Theme.of(context).colorScheme.onPrimaryContainer,
              elevation: 1,
            );
          },
        ),
        body: SafeArea(
          child: BlocConsumer<UserProfileCubit, UserProfileState>(
            listener: (context, state) {
              if (state is UserProfileEmailConflict) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(l10n.userProfileEmailConflict),
                      backgroundColor: Theme.of(context).colorScheme.error,
                    ),
                  );
              }

              if (state is UserProfileError) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(l10n.errorUnknown),
                      backgroundColor: Theme.of(context).colorScheme.error,
                    ),
                  );
              }

              if (state is UserProfileSuccess) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(l10n.userProfileEditSuccessMessage),
                      backgroundColor: Colors.green[300],
                    ),
                  );

                context.read<UserProfileCubit>().fetchData();
              }
            },
            buildWhen: (previous, current) =>
                current is UserProfileLoading || current is UserProfileReady,
            builder: (context, state) {
              if (state is UserProfileReady) {
                final initialValues = state.userProfile;

                return Column(
                  children: [
                    HeaderText(title: l10n.userProfileEditLabel),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(
                          top: 8,
                          bottom: 16,
                          left: 16,
                          right: 16,
                        ),
                        child: FormBuilder(
                          key: _formKey,
                          autovalidateMode: _autoValidate
                              ? AutovalidateMode.always
                              : AutovalidateMode.disabled,
                          child: Column(
                            children: [
                              UserProfileFieldEmail(
                                initialValue: initialValues?.email,
                              ),
                              const SizedBox(height: 16),
                              UserProfileFieldName(
                                initialValue: initialValues?.name,
                              ),
                              const SizedBox(height: 16),
                              UserProfileFieldMarketing(
                                initialValue: initialValues?.acceptedMarketing,
                              ),
                              if (initialValues?.type == UserType.survivor) ...[
                                const SizedBox(height: 16),
                                UserProfileFieldAgeGroup(
                                  initialValue:
                                      initialValues?.survivor?.ageGroup,
                                ),
                                const SizedBox(height: 16),
                                UserProfileFieldGender(
                                  initialValue: initialValues?.survivor?.gender,
                                ),
                                const SizedBox(height: 16),
                                UserProfileFieldLastStroke(
                                  initialValue:
                                      initialValues?.survivor?.lastStroke,
                                ),
                                const SizedBox(height: 16),
                                UserProfileFieldMoreThanOneStroke(
                                  initialValue: initialValues
                                      ?.survivor?.moreThanOneStroke,
                                ),
                                const SizedBox(height: 16),
                                UserProfileFieldAutonomyLevel(
                                  initialValue:
                                      initialValues?.survivor?.autonomyLevel,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }

              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }
}
