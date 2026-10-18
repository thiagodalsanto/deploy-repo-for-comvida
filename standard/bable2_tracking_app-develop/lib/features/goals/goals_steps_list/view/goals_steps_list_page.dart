import 'dart:collection';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_list/bloc/goals_steps_list_bloc.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoalsStepsListPage extends StatelessWidget {
  const GoalsStepsListPage({
    required this.goalId,
    super.key,
  });

  final String goalId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: BlocProvider.of<GoalsStepsListBloc>(context)
        ..add(GoalsStepsListFetchEvent(goalId: goalId)),
      child: GoalsStepsListView(
        goalId: goalId,
      ),
    );
  }
}

class GoalsStepsListView extends StatefulWidget {
  const GoalsStepsListView({
    required this.goalId,
    super.key,
  });

  final String goalId;

  @override
  State<GoalsStepsListView> createState() => _GoalsStepsListViewState();
}

class _GoalsStepsListViewState extends State<GoalsStepsListView>
    with AutomaticKeepAliveClientMixin<GoalsStepsListView> {
  final LinkedHashSet<GoalStepSummary> _goalSteps = LinkedHashSet();

  final ScrollController _scrollController = ScrollController();

  void _openDetailsScreen(
    BuildContext context,
    String goalId,
    String goalStepId,
  ) {
    context.beamToNamed(
      RouterRoutes.goalStepDetails(goalId, goalStepId),
    );
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final l10n = context.l10n;

    return Column(
      children: [
        HeaderText(
          title: l10n.goalsStepsTitle,
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () {
              final goalsStepsListBloc = context.read<GoalsStepsListBloc>()
                ..add(GoalsStepsListRefreshEvent(goalId: widget.goalId));

              return goalsStepsListBloc.stream.firstWhere(
                (element) => element is! GoalsStepsListRefreshing,
              );
            },
            child: BlocConsumer<GoalsStepsListBloc, GoalsStepsListState>(
              listener: (context, state) {
                if (state is GoalsStepsListError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is GoalsStepsListLoading ||
                    state is GoalsStepsListRefreshing) {
                  _goalSteps.clear();
                }
              },
              buildWhen: (previous, current) =>
                  current is GoalsStepsListLoaded ||
                  current is GoalsStepsListLoading,
              builder: (context, state) {
                if (state is GoalsStepsListLoaded) {
                  _goalSteps.addAll(state.data);

                  return ListView.separated(
                    controller: _scrollController
                      ..addListener(() {
                        if (listIsBottom(_scrollController)) {
                          context.read<GoalsStepsListBloc>().add(
                                GoalsStepsListFetchMoreEvent(
                                  goalId: widget.goalId,
                                ),
                              );
                        }
                      }),
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(
                      bottom: 88,
                      left: 16,
                      right: 16,
                    ),
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemCount: _goalSteps.length,
                    itemBuilder: (context, index) {
                      final goalStep = _goalSteps.elementAt(index);

                      return GoalStepCard(
                        step: goalStep.step,
                        description: goalStep.description,
                        createdAt: goalStep.createdAt,
                        started: goalStep.started,
                        startedAt: goalStep.startedAt,
                        finished: goalStep.finished,
                        finishedAt: goalStep.finishedAt,
                        onPressed: () => _openDetailsScreen(
                          context,
                          widget.goalId,
                          goalStep.id,
                        ),
                      );
                    },
                  );
                }

                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ),
      ],
    );
  }
}
