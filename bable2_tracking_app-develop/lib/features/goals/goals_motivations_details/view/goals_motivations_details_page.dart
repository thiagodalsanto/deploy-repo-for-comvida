import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals_motivations_details/goals_motivations_details.dart';
import 'package:bable2_tracking_app/features/goals/goals_motivations_list/goals_motivations_list.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoalsMotivationsDetailsPage extends StatelessWidget {
  const GoalsMotivationsDetailsPage({
    required this.goalId,
    required this.motivationId,
    super.key,
  });

  final String goalId;
  final String motivationId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<GoalsMotivationsDetailsCubit>(context)
            ..fetchData(goalId, motivationId),
        ),
        BlocProvider(
          create: (context) => GoalsMotivationsActionsCubit(
            bable2Repository: context.read<Bable2Repository>(),
            goalId: goalId,
          ),
        ),
      ],
      child: GoalsMotivationsDetailsView(
        goalId: goalId,
        motivationId: motivationId,
      ),
    );
  }
}

class GoalsMotivationsDetailsView extends StatefulWidget {
  const GoalsMotivationsDetailsView({
    required this.goalId,
    required this.motivationId,
    super.key,
  });

  final String goalId;
  final String motivationId;

  @override
  State<GoalsMotivationsDetailsView> createState() =>
      _GoalsMotivationsDetailsViewState();
}

class _GoalsMotivationsDetailsViewState
    extends State<GoalsMotivationsDetailsView> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentTheme = UILightTheme.goals;

    // TODO Reimplement Dark theme
    // final currentTheme =
    //     MediaQuery.of(context).platformBrightness == Brightness.light
    //         ? UILightTheme.goals
    //         : UIDarkTheme.goals;

    void onEditTap() {
      context.beamToNamed(
        RouterRoutes.goalMotivationEdit(widget.goalId, widget.motivationId),
      );
    }

    void onDeleteTap() {
      showDialog<void>(
        context: context,
        builder: (_) => Theme(
          data: currentTheme,
          child: AlertDialog(
  title: Text(l10n.goalsMotivationsDelete),
  content: Text(l10n.goalsMotivationsDeleteConfirm),
  actions: [
  TextButton(onPressed: () { Navigator.of(context).maybePop(); }, child: Text(l10n.labelCancel)),
  TextButton(onPressed: () { Navigator.of(context).maybePop(); context
                  .read<GoalsMotivationsActionsCubit>()
                  .deleteMotivation(widget.motivationId); }, child: Text(l10n.labelDelete)),
],
),
        ),
      );
    }

    return BlocListener<GoalsMotivationsActionsCubit,
        GoalsMotivationsActionsState>(
      listener: (context, state) {
        if (state is GoalsMotivationsActionsError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(l10n.errorUnknown),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
        }

        if (state is GoalsMotivationsActionsDeleteSuccess) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(l10n.goalsMotivationsDeleteSuccessMessage),
                backgroundColor: Colors.green[300],
              ),
            );

          // Refresh the goal's motivations list
          context
              .read<GoalsMotivationsListBloc>()
              .add(GoalsMotivationsListFetchEvent(goalId: widget.goalId));

          Navigator.of(context).maybePop();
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
            floatingActionButton: SpeedDial(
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
              ],
),
            body: SafeArea(
              child: Column(
                children: [
                  HeaderText(
                    title: l10n.labelDetails,
                  ),
                  BlocConsumer<GoalsMotivationsDetailsCubit,
                      GoalsMotivationsDetailsState>(
                    listener: (context, state) {
                      if (state is GoalsMotivationsDetailsError) {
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
                      if (state is GoalsMotivationsDetailsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is GoalsMotivationsDetailsLoaded) {
                        final goalMotivation = state.data!;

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
                                  title: l10n.goalsFieldDescriptionLabel,
                                  child: Text(
                                    goalMotivation.description,
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsField(
                                  title: l10n.fieldCreatedAtLabel,
                                  child: DateFormatText(
                                    dateTime: goalMotivation.createdAt,
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsField(
                                  title: l10n.fieldUpdatedAtLabel,
                                  child: goalMotivation.updatedAt == null
                                      ? const Text('')
                                      : DateFormatText(
                                          dateTime: goalMotivation.updatedAt,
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
