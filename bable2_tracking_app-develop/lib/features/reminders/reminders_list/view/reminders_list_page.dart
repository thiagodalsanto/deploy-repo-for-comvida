import 'dart:collection';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_list/reminders_list.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RemindersListPage extends StatelessWidget {
  const RemindersListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RemindersListView();
  }
}

class RemindersListView extends StatelessWidget {
  RemindersListView({super.key});

  final LinkedHashSet<ReminderSummary> _reminders = LinkedHashSet();
  final ScrollController _scrollController = ScrollController();

  void _openDetailsScreen(BuildContext context, String reminderId) {
    context.beamToNamed(RouterRoutes.remindersDetails(reminderId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        HeaderText(title: l10n.remindersTitle),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () {
              final remindersListBloc = context.read<RemindersListBloc>()
                ..add(RemindersListRefreshEvent());

              return remindersListBloc.stream.firstWhere(
                (element) => element is! RemindersListRefreshing,
              );
            },
            child: BlocConsumer<RemindersListBloc, RemindersListState>(
              listener: (context, state) {
                if (state is RemindersListError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is RemindersListLoading || state is RemindersListRefreshing) {
                  _reminders.clear();
                }
              },
              buildWhen: (previous, current) =>
                  current is RemindersListLoaded || current is RemindersListLoading,
              builder: (context, state) {
                if (state is RemindersListLoaded) {
                  _reminders.addAll(state.data);

                  return ListView.separated(
                    controller: _scrollController
                      ..addListener(() {
                        if (listIsBottom(_scrollController)) {
                          context.read<RemindersListBloc>().add(RemindersListFetchMoreEvent());
                        }
                      }),
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 88, left: 16, right: 16),
                    separatorBuilder: (context, index) => const SizedBox(height: 8),
                    itemCount: _reminders.length,
                    itemBuilder: (context, index) {
                      final reminder = _reminders.elementAt(index);

                      return ReminderCard(
                        category: reminder.category,
                        createdAt: reminder.createdAt,
                        onPressed: () => _openDetailsScreen(context, reminder.id),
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
