import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_details/goals_steps_details.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_details/widgets/goals_steps_create_diary_entry_dialog.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_list/goals_steps_list.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoalsStepsDetailsPage extends StatelessWidget {
  const GoalsStepsDetailsPage({
    required this.goalId,
    required this.stepId,
    super.key,
  });

  final String goalId;
  final String stepId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<GoalsStepsDetailsCubit>(context)
            ..fetchData(goalId, stepId),
        ),
        BlocProvider(
          create: (context) => GoalsStepsActionsCubit(
            bable2Repository: context.read<Bable2Repository>(),
            goalId: goalId,
          ),
        ),
      ],
      child: GoalsStepsDetailsView(
        goalId: goalId,
        stepId: stepId,
      ),
    );
  }
}

class GoalsStepsDetailsView extends StatefulWidget {
  const GoalsStepsDetailsView({
    required this.goalId,
    required this.stepId,
    super.key,
  });

  final String goalId;
  final String stepId;

  @override
  State<GoalsStepsDetailsView> createState() => _GoalsStepsDetailsViewState();
}

class _GoalsStepsDetailsViewState extends State<GoalsStepsDetailsView> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentTheme = UILightTheme.goals;

    // TODO Reimplement Dark theme
    // final currentTheme =
    //     MediaQuery.of(context).platformBrightness == Brightness.light
    //         ? UILightTheme.goals
    //         : UIDarkTheme.goals;

    void onCreateDiaryEntryTap() {
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => Theme(
          data: UILightTheme.goals,
          child: BlocProvider.value(
            value: BlocProvider.of<GoalsStepsActionsCubit>(context),
            child: GoalsStepsCreateDiaryEntryDialog(stepId: widget.stepId),
          ),
        ),
      );
    }

    void onStepMoveUpTap() {
      showDialog<void>(
        context: context,
        builder: (_) => Theme(
          data: currentTheme,
          child: AlertDialog(
  title: Text(l10n.goalsStepsMoveUpLabel),
  content: Text(l10n.goalsStepsMoveUpConfirm),
  actions: [
  TextButton(onPressed: () { Navigator.of(context).maybePop(); }, child: Text(l10n.labelCancel)),
  TextButton(onPressed: () { Navigator.of(context).maybePop(); context.read<GoalsStepsActionsCubit>().stepUp(widget.stepId); }, child: Text(l10n.labelConfirm)),
],
),
        ),
      );
    }

    void onStepMoveDownTap() {
      showDialog<void>(
        context: context,
        builder: (_) => Theme(
          data: currentTheme,
          child: AlertDialog(
  title: Text(l10n.goalsStepsMoveDownLabel),
  content: Text(l10n.goalsStepsMoveDownConfirm),
  actions: [
  TextButton(onPressed: () { Navigator.of(context).maybePop(); }, child: Text(l10n.labelCancel)),
  TextButton(onPressed: () { Navigator.of(context).maybePop(); context.read<GoalsStepsActionsCubit>().stepDown(widget.stepId); }, child: Text(l10n.labelConfirm)),
],
),
        ),
      );
    }

    void onEditTap() {
      context.beamToNamed(
        RouterRoutes.goalStepEdit(widget.goalId, widget.stepId),
      );
    }

    void onDeleteTap() {
      showDialog<void>(
        context: context,
        builder: (_) => Theme(
          data: currentTheme,
          child: AlertDialog(
  title: Text(l10n.goalsStepsDelete),
  content: Text(l10n.goalsStepsDeleteConfirm),
  actions: [
  TextButton(onPressed: () { Navigator.of(context).maybePop(); }, child: Text(l10n.labelCancel)),
  TextButton(onPressed: () { Navigator.of(context).maybePop(); context.read<GoalsStepsActionsCubit>().deleteStep(widget.stepId); }, child: Text(l10n.labelDelete)),
],
),
        ),
      );
    }

    return BlocListener<GoalsStepsActionsCubit, GoalsStepsActionsState>(
      listener: (context, state) {
        if (state is GoalsStepsActionsError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(l10n.errorUnknown),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
        }

        if (state is GoalsStepsActionsDeleteSuccess) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(l10n.goalsStepsDeleteSuccessMessage),
                backgroundColor: Colors.green[300],
              ),
            );

          // Refresh the goal's steps list
          context
              .read<GoalsStepsListBloc>()
              .add(GoalsStepsListFetchEvent(goalId: widget.goalId));

          Navigator.of(context).maybePop();
        }

        if (state is GoalsStepsActionsStepUpSuccess ||
            state is GoalsStepsActionsStepDownSuccess) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(l10n.goalsStepsMoveSuccessMessage),
                backgroundColor: Colors.green[300],
              ),
            );

          // Refresh the step details
          context
              .read<GoalsStepsDetailsCubit>()
              .fetchData(widget.goalId, widget.stepId);

          // Refresh the goal's steps list
          context
              .read<GoalsStepsListBloc>()
              .add(GoalsStepsListFetchEvent(goalId: widget.goalId));
        }

        if (state is GoalsStepsActionsCreateDiaryEntrySuccess) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(l10n.goalsStepsCreateDiaryEntrySuccessMessage),
                backgroundColor: Colors.green[300],
              ),
            );
        }
      },
      child: WillPopScope(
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
              leading: IconButton(icon: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.onSurface, size: 24), onPressed: () => Navigator.of(context).maybePop()),
            ),
            floatingActionButton:
                BlocBuilder<GoalsStepsDetailsCubit, GoalsStepsDetailsState>(
              builder: (context, state) {
                return SpeedDial(
  icon: Icons.more_vert,
  activeIcon: Icons.close,
  tooltip: l10n.labelActions,
  children: [
                      SpeedDialChild(
  child: Icon(Icons.delete),
  label: l10n.labelDelete,
  onTap: onDeleteTap,
),
                      SpeedDialChild(
  child: Icon(Icons.edit),
  label: l10n.labelEdit,
  onTap: onEditTap,
),
                      if (!(state.data?.isLastStep ?? true))
                        SpeedDialChild(
  child: Icon(Icons.arrow_downward),
  label: l10n.goalsStepsMoveDownLabel,
  onTap: onStepMoveDownTap,
),
                      if (!(state.data?.isFirstStep ?? true))
                        SpeedDialChild(
  child: Icon(Icons.arrow_upward),
  label: l10n.goalsStepsMoveUpLabel,
  onTap: onStepMoveUpTap,
),
                      SpeedDialChild(
  child: Icon(Icons.menu_book),
  label: l10n.goalsStepCreateDiaryEntry,
  onTap: onCreateDiaryEntryTap,
),
                  ],
);
              },
            ),
            body: SafeArea(
              child: Column(
                children: [
                  HeaderText(
                    title: l10n.labelDetails,
                  ),
                  BlocConsumer<GoalsStepsDetailsCubit, GoalsStepsDetailsState>(
                    listener: (context, state) {
                      if (state is GoalsStepsDetailsError) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(l10n.errorUnknown),
                              backgroundColor:
                                  Theme.of(context).colorScheme.error,
                            ),
                          );

                        Navigator.of(context).maybePop();
                      }
                    },
                    builder: (context, state) {
                      if (state is GoalsStepsDetailsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is GoalsStepsDetailsLoaded) {
                        final goalStep = state.data!;

                        return Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.only(
                              bottom: 88,
                              left: 16,
                              right: 16,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                DetailsField(
                                  title: l10n.goalsFieldStepNumberLabel,
                                  child: Text(
                                    goalStep.step.toString(),
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsField(
                                  title: l10n.goalsFieldDescriptionLabel,
                                  child: Text(
                                    goalStep.description,
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsField(
                                  title: l10n.fieldCreatedAtLabel,
                                  child: DateFormatText(
                                    dateTime: goalStep.createdAt,
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsField(
                                  title: l10n.goalsFieldStartedAtLabel,
                                  child: goalStep.startedAt == null
                                      ? const Text('')
                                      : DateFormatText(
                                          dateTime: goalStep.startedAt,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                ),
                                DetailsField(
                                  title: l10n.goalsFieldFinishedAtLabel,
                                  child: goalStep.finishedAt == null
                                      ? const Text('')
                                      : DateFormatText(
                                          dateTime: goalStep.finishedAt,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                ),
                                DetailsField(
                                  title: l10n.fieldUpdatedAtLabel,
                                  child: goalStep.updatedAt == null
                                      ? const Text('')
                                      : DateFormatText(
                                          dateTime: goalStep.updatedAt,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
