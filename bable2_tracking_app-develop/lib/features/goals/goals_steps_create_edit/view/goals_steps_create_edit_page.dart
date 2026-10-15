import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals_details/goals_details.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_create_edit/goals_steps_create_edit.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_details/goals_steps_details.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_list/goals_steps_list.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class GoalsStepsCreateEditPage extends StatelessWidget {
  const GoalsStepsCreateEditPage({required this.goalId, super.key, this.stepId});

  final String goalId;
  final String? stepId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GoalsStepsCreateEditCubit(bable2Repository: context.read<Bable2Repository>(), goalId: goalId)
            ..fetchData(stepId),
      child: GoalsStepsCreateEditView(goalId: goalId),
    );
  }
}

class GoalsStepsCreateEditView extends StatefulWidget {
  const GoalsStepsCreateEditView({required this.goalId, super.key});

  final String goalId;

  @override
  State<GoalsStepsCreateEditView> createState() => _GoalsStepsCreateEditViewState();
}

class _GoalsStepsCreateEditViewState extends State<GoalsStepsCreateEditView> {
  late bool _autoValidate;
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();

    _autoValidate = false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentTheme = UILightTheme.goals;

    // TODO Reimplement Dark theme
    // final currentTheme =
    //     MediaQuery.of(context).platformBrightness == Brightness.light
    //         ? UILightTheme.goals
    //         : UIDarkTheme.goals;

    void onSubmit() {
      if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
        setState(() {
          _autoValidate = true;
        });
        return;
      }

      context.read<GoalsStepsCreateEditCubit>().submitForm();
    }

    return WillPopScope(
      onWillPop: () async {
        context.beamBack();
        return false;
      },
      child: Theme(
        data: currentTheme,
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
          floatingActionButton: BlocBuilder<GoalsStepsCreateEditCubit, GoalsStepsCreateEditState>(
            buildWhen: (previous, current) =>
                previous is GoalsStepsCreateEditSubmitting ||
                current is GoalsStepsCreateEditSubmitting ||
                current is GoalsStepsCreateEditReady,
            builder: (context, state) {
              if (state is GoalsStepsCreateEditSubmitting) {
                return FloatingActionButton(
                  onPressed: null,
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                );
              }

              final isNewEntry = context.read<GoalsStepsCreateEditCubit>().isNewEntry;
              return AssistiveUIButton(
                onPressed: onSubmit,
                label: isNewEntry == true ? l10n.labelAdd : l10n.labelSave,
                icon: isNewEntry == true ? Icons.add : Icons.save,
                size: const Size(160, 56),
                color: Theme.of(context).colorScheme.primaryContainer,
                fontColor: Theme.of(context).colorScheme.onPrimaryContainer,
                elevation: 1,
              );
            },
          ),
          body: SafeArea(
            child: BlocConsumer<GoalsStepsCreateEditCubit, GoalsStepsCreateEditState>(
              listener: (context, state) {
                if (state is GoalsStepsCreateEditError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is GoalsStepsCreateEditSuccess) {
                  if (state.isNewEntry == false) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.goalsStepsEditSuccessMessage),
                          backgroundColor: Colors.green[300],
                        ),
                      );

                    // Refresh the details
                    if (state.goalStep != null) {
                      context.read<GoalsStepsDetailsCubit>().fetchData(
                        widget.goalId,
                        state.goalStep!.id,
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.goalsStepsCreateSuccessMessage),
                          backgroundColor: Colors.green[300],
                        ),
                      );
                  }

                  // Refresh the goal details
                  context.read<GoalsDetailsCubit>().fetchData(widget.goalId);

                  // Refresh the goal steps list
                  context.read<GoalsStepsListBloc>().add(
                    GoalsStepsListFetchEvent(goalId: widget.goalId),
                  );

                  Navigator.of(context).maybePop();
                }
              },
              buildWhen: (previous, current) =>
                  current is GoalsStepsCreateEditLoading || current is GoalsStepsCreateEditReady,
              builder: (context, state) {
                if (state is GoalsStepsCreateEditReady) {
                  final initialValues = state.goalStep;

                  return Column(
                    children: [
                      HeaderText(
                        title: state.isNewEntry == true
                            ? l10n.goalsStepsNewLabel
                            : l10n.goalsStepsEditLabel,
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(top: 8, bottom: 88, left: 16, right: 16),
                          child: FormBuilder(
                            key: _formKey,
                            autovalidateMode: _autoValidate
                                ? AutovalidateMode.always
                                : AutovalidateMode.disabled,
                            child: Column(
                              children: [
                                if (state.isNewEntry == true) ...[
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Text(
                                      l10n.goalsStepsCreateEntryHeader,
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context).textTheme.headlineMedium,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                FormBuilderTextField(
                                  name: 'description',
                                  decoration: InputDecoration(
                                    labelText: l10n.goalsFieldDescriptionLabel,
                                  ),
                                  validator: FormBuilderValidators.required(),
                                  minLines: 3,
                                  maxLines: null,
                                  autofocus: true,
                                  keyboardType: TextInputType.multiline,
                                  initialValue: initialValues?.description,
                                  onSaved: (newValue) =>
                                      context
                                              .read<GoalsStepsCreateEditCubit>()
                                              .goalStepFields
                                              .description =
                                          newValue,
                                  onSubmitted: (_) => onSubmit(),
                                ),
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
      ),
    );
  }
}
