import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals_create_edit/cubit/goals_create_edit_cubit.dart';
import 'package:bable2_tracking_app/features/goals/goals_details/cubit/goals_details_cubit.dart';
import 'package:bable2_tracking_app/features/goals/goals_list/bloc/goals_list_bloc.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class GoalsCreateEditPage extends StatelessWidget {
  const GoalsCreateEditPage({super.key, this.goalId});

  final String? goalId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GoalsCreateEditCubit(bable2Repository: context.read<Bable2Repository>())..fetchData(goalId),
      child: const GoalsCreateEditView(),
    );
  }
}

class GoalsCreateEditView extends StatefulWidget {
  const GoalsCreateEditView({super.key});

  @override
  State<GoalsCreateEditView> createState() => _GoalsCreateEditViewState();
}

class _GoalsCreateEditViewState extends State<GoalsCreateEditView> {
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

      context.read<GoalsCreateEditCubit>().submitForm();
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
          floatingActionButton: BlocBuilder<GoalsCreateEditCubit, GoalsCreateEditState>(
            buildWhen: (previous, current) =>
                previous is GoalsCreateEditSubmitting ||
                current is GoalsCreateEditSubmitting ||
                current is GoalsCreateEditReady,
            builder: (context, state) {
              if (state is GoalsCreateEditSubmitting) {
                return FloatingActionButton(
                  onPressed: null,
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                );
              }

              final isNewEntry = context.read<GoalsCreateEditCubit>().isNewEntry;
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
            child: BlocConsumer<GoalsCreateEditCubit, GoalsCreateEditState>(
              listener: (context, state) {
                if (state is GoalsCreateEditError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is GoalsCreateEditSuccess) {
                  if (state.isNewEntry == false) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.goalsEditSuccessMessage),
                          backgroundColor: Colors.green[300],
                        ),
                      );

                    // Refresh the details
                    if (state.goal != null) {
                      context.read<GoalsDetailsCubit>().fetchData(state.goal!.id);
                    }
                  } else {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.goalsCreateSuccessMessage),
                          backgroundColor: Colors.green[300],
                        ),
                      );
                  }

                  // Refresh the goals list
                  context.read<GoalsListBloc>()
                    ..clearFilters()
                    ..add(GoalsListFetchEvent());

                  Navigator.of(context).maybePop();
                }
              },
              buildWhen: (previous, current) =>
                  current is GoalsCreateEditLoading || current is GoalsCreateEditReady,
              builder: (context, state) {
                if (state is GoalsCreateEditReady) {
                  final initialValues = state.goal;

                  return Column(
                    children: [
                      HeaderText(
                        title: state.isNewEntry == true ? l10n.goalsNewLabel : l10n.goalsEditLabel,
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
                                      l10n.goalsCreateEntryHeader,
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context).textTheme.headlineMedium,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                FormBuilderTextField(
                                  name: 'goal',
                                  decoration: InputDecoration(labelText: l10n.goalsFieldGoalLabel),
                                  validator: FormBuilderValidators.required(),
                                  minLines: 3,
                                  maxLines: null,
                                  autofocus: true,
                                  keyboardType: TextInputType.multiline,
                                  initialValue: initialValues?.goal,
                                  onSaved: (newValue) =>
                                      context.read<GoalsCreateEditCubit>().goalFields.goal = newValue,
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
