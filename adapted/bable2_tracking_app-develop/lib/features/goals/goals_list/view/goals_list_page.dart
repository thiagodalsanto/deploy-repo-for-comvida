import 'dart:collection';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/goals/goals_list/bloc/goals_list_bloc.dart';
import 'package:bable2_tracking_app/features/goals/goals_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoalsListPage extends StatelessWidget {
  const GoalsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GoalsListView();
  }
}

class GoalsListView extends StatelessWidget {
  GoalsListView({super.key});

  final LinkedHashSet<GoalSummary> _goals = LinkedHashSet();
  final ScrollController _scrollController = ScrollController();

  void _openDetailsScreen(BuildContext context, String goalId) {
    context.beamToNamed(RouterRoutes.goalDetails(goalId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        HeaderText(title: l10n.goalsTitle),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () {
              final goalsListBloc = context.read<GoalsListBloc>()..add(GoalsListRefreshEvent());

              return goalsListBloc.stream.firstWhere((element) => element is! GoalsListRefreshing);
            },
            child: BlocConsumer<GoalsListBloc, GoalsListState>(
              listener: (context, state) {
                if (state is GoalsListError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is GoalsListLoading || state is GoalsListRefreshing) {
                  _goals.clear();
                }
              },
              buildWhen: (previous, current) =>
                  current is GoalsListLoaded || current is GoalsListLoading,
              builder: (context, state) {
                if (state is GoalsListLoaded) {
                  _goals.addAll(state.data);

                  return ListView.separated(
                    controller: _scrollController
                      ..addListener(() {
                        if (listIsBottom(_scrollController)) {
                          context.read<GoalsListBloc>().add(GoalsListFetchMoreEvent());
                        }
                      }),
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 88, left: 16, right: 16),
                    separatorBuilder: (context, index) => const SizedBox(height: 8),
                    itemCount: _goals.length,
                    itemBuilder: (context, index) {
                      final goal = _goals.elementAt(index);

                      return GoalCard(
                        goal: goal.goal,
                        createdAt: goal.createdAt,
                        startedAt: goal.startedAt,
                        finishedAt: goal.finishedAt,
                        onPressed: () => _openDetailsScreen(context, goal.id),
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
