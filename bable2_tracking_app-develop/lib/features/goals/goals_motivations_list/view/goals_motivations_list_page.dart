import 'dart:collection';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/goals/goals_motivations_list/bloc/goals_motivations_list_bloc.dart';
import 'package:bable2_tracking_app/features/goals/goals_motivations_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoalsMotivationsListPage extends StatelessWidget {
  const GoalsMotivationsListPage({
    required this.goalId,
    super.key,
  });

  final String goalId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: BlocProvider.of<GoalsMotivationsListBloc>(context)
        ..add(GoalsMotivationsListFetchEvent(goalId: goalId)),
      child: GoalsMotivationsListView(
        goalId: goalId,
      ),
    );
  }
}

class GoalsMotivationsListView extends StatefulWidget {
  const GoalsMotivationsListView({
    required this.goalId,
    super.key,
  });

  final String goalId;

  @override
  State<GoalsMotivationsListView> createState() =>
      _GoalsMotivationsListViewState();
}

class _GoalsMotivationsListViewState extends State<GoalsMotivationsListView>
    with AutomaticKeepAliveClientMixin<GoalsMotivationsListView> {
  final LinkedHashSet<GoalMotivationSummary> _goalMotivations = LinkedHashSet();

  final ScrollController _scrollController = ScrollController();

  void _openDetailsScreen(
    BuildContext context,
    String goalId,
    String goalMotivationId,
  ) {
    context.beamToNamed(
      RouterRoutes.goalMotivationDetails(goalId, goalMotivationId),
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
          title: l10n.goalsMotivationsTitle,
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () {
              final goalsMotivationsListBloc = context
                  .read<GoalsMotivationsListBloc>()
                ..add(GoalsMotivationsListRefreshEvent(goalId: widget.goalId));

              return goalsMotivationsListBloc.stream.firstWhere(
                (element) => element is! GoalsMotivationsListRefreshing,
              );
            },
            child: BlocConsumer<GoalsMotivationsListBloc,
                GoalsMotivationsListState>(
              listener: (context, state) {
                if (state is GoalsMotivationsListError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is GoalsMotivationsListLoading ||
                    state is GoalsMotivationsListRefreshing) {
                  _goalMotivations.clear();
                }
              },
              buildWhen: (previous, current) =>
                  current is GoalsMotivationsListLoaded ||
                  current is GoalsMotivationsListLoading,
              builder: (context, state) {
                if (state is GoalsMotivationsListLoaded) {
                  _goalMotivations.addAll(state.data);

                  return ListView.separated(
                    controller: _scrollController
                      ..addListener(() {
                        if (listIsBottom(_scrollController)) {
                          context.read<GoalsMotivationsListBloc>().add(
                                GoalsMotivationsListFetchMoreEvent(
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
                    itemCount: _goalMotivations.length,
                    itemBuilder: (context, index) {
                      final goalMotivation = _goalMotivations.elementAt(index);

                      return GoalMotivationCard(
                        description: goalMotivation.description,
                        createdAt: goalMotivation.createdAt,
                        onPressed: () => _openDetailsScreen(
                          context,
                          widget.goalId,
                          goalMotivation.id,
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
