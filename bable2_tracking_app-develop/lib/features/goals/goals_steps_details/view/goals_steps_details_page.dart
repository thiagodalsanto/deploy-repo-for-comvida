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
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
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
          child: AssistiveUIAlertDialog(
            title: l10n.goalsStepsMoveUpLabel,
            content: l10n.goalsStepsMoveUpConfirm,
            cancelText: l10n.labelCancel,
            confirmText: l10n.labelConfirm,
            backgroundColor: currentTheme.colorScheme.surface,
            titleColor: currentTheme.colorScheme.onSurface,
            contentColor: currentTheme.colorScheme.onSurfaceVariant,
            cancelBackgroundColor: currentTheme.colorScheme.surfaceContainerHighest,
            cancelTextColor: currentTheme.colorScheme.onSurfaceVariant,
            confirmBackgroundColor: currentTheme.colorScheme.primary,
            confirmTextColor: currentTheme.colorScheme.onPrimary,
            onConfirm: () {
              context.read<GoalsStepsActionsCubit>().stepUp(widget.stepId);
            },
            enableHaptic: true,
            showFeedback: true,
          ),
        ),
      );
    }

    void onStepMoveDownTap() {
      showDialog<void>(
        context: context,
        builder: (_) => Theme(
          data: currentTheme,
          child: AssistiveUIAlertDialog(
            title: l10n.goalsStepsMoveDownLabel,
            content: l10n.goalsStepsMoveDownConfirm,
            cancelText: l10n.labelCancel,
            confirmText: l10n.labelConfirm,
            backgroundColor: currentTheme.colorScheme.surface,
            titleColor: currentTheme.colorScheme.onSurface,
            contentColor: currentTheme.colorScheme.onSurfaceVariant,
            cancelBackgroundColor: currentTheme.colorScheme.surfaceContainerHighest,
            cancelTextColor: currentTheme.colorScheme.onSurfaceVariant,
            confirmBackgroundColor: currentTheme.colorScheme.primary,
            confirmTextColor: currentTheme.colorScheme.onPrimary,
            onConfirm: () {
              context.read<GoalsStepsActionsCubit>().stepDown(widget.stepId);
            },
            enableHaptic: true,
            showFeedback: true,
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
          child: AssistiveUIAlertDialog(
            title: l10n.goalsStepsDelete,
            content: l10n.goalsStepsDeleteConfirm,
            cancelText: l10n.labelCancel,
            confirmText: l10n.labelDelete,
            backgroundColor: currentTheme.colorScheme.surface,
            titleColor: currentTheme.colorScheme.onSurface,
            contentColor: currentTheme.colorScheme.onSurfaceVariant,
            cancelBackgroundColor: currentTheme.colorScheme.surfaceContainerHighest,
            cancelTextColor: currentTheme.colorScheme.onSurfaceVariant,
            confirmBackgroundColor: currentTheme.colorScheme.error,
            confirmTextColor: currentTheme.colorScheme.onError,
            onConfirm: () {
              context.read<GoalsStepsActionsCubit>().deleteStep(widget.stepId);
            },
            enableHaptic: true,
            showFeedback: true,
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
            floatingActionButton:
                BlocBuilder<GoalsStepsDetailsCubit, GoalsStepsDetailsState>(
              builder: (context, state) {
                return AssistiveUIActionMenu(
                  label: l10n.labelActions,
                  activeLabel: l10n.labelClose,
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  fontColor: Theme.of(context).colorScheme.onSecondaryContainer,
                  itemColor: Theme.of(context).colorScheme.secondaryContainer,
                  itemFontColor: Theme.of(context).colorScheme.onSecondaryContainer,
                  children: [
                      AssistiveUIActionMenuItem(
                        label: l10n.labelDelete,
                        icon: Icons.delete,
                        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                        foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
                        onPressed: onDeleteTap,
                      ),
                      AssistiveUIActionMenuItem(
                        label: l10n.labelEdit,
                        icon: Icons.edit,
                        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                        foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
                        onPressed: onEditTap,
                      ),
                      if (!(state.data?.isLastStep ?? true))
                        AssistiveUIActionMenuItem(
                          label: l10n.goalsStepsMoveDownLabel,
                          icon: Icons.arrow_downward,
                          backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                          foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
                          onPressed: onStepMoveDownTap,
                        ),
                      if (!(state.data?.isFirstStep ?? true))
                        AssistiveUIActionMenuItem(
                          label: l10n.goalsStepsMoveUpLabel,
                          icon: Icons.arrow_upward,
                          backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                          foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
                          onPressed: onStepMoveUpTap,
                        ),
                      AssistiveUIActionMenuItem(
                        label: l10n.goalsStepCreateDiaryEntry,
                        icon: Icons.menu_book,
                        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                        foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
                        onPressed: onCreateDiaryEntryTap,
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
