import 'dart:collection';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_tracking_app/features/diary/diary_list/diary_list.dart';
import 'package:bable2_tracking_app/features/diary/diary_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiaryListPage extends StatelessWidget {
  const DiaryListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DiaryListView();
  }
}

class DiaryListView extends StatelessWidget {
  DiaryListView({super.key});

  final LinkedHashSet<DiaryEntrySummary> _diaryEntries = LinkedHashSet();
  final ScrollController _scrollController = ScrollController();

  void _openDetailsScreen(BuildContext context, String diaryEntryId) {
    context.beamToNamed(RouterRoutes.diaryEntryDetails(diaryEntryId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        HeaderText(title: l10n.diaryTitle),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () {
              final diaryListBloc = context.read<DiaryListBloc>()..add(DiaryListRefreshEvent());

              return diaryListBloc.stream.firstWhere((element) => element is! DiaryListRefreshing);
            },
            child: BlocConsumer<DiaryListBloc, DiaryListState>(
              listener: (context, state) {
                if (state is DiaryListError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.errorUnknown),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                }

                if (state is DiaryListLoading || state is DiaryListRefreshing) {
                  _diaryEntries.clear();
                }
              },
              buildWhen: (previous, current) =>
                  current is DiaryListLoaded || current is DiaryListLoading,
              builder: (context, state) {
                if (state is DiaryListLoaded) {
                  _diaryEntries.addAll(state.data);

                  return ListView.separated(
                    controller: _scrollController
                      ..addListener(() {
                        if (listIsBottom(_scrollController)) {
                          context.read<DiaryListBloc>().add(DiaryListFetchMoreEvent());
                        }
                      }),
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 88, left: 16, right: 16),
                    separatorBuilder: (context, index) => const SizedBox(height: 8),
                    itemCount: _diaryEntries.length,
                    itemBuilder: (context, index) {
                      final diaryEntry = _diaryEntries.elementAt(index);

                      return DiaryEntryCard(
                        category: diaryEntry.category,
                        isManualEntry: diaryEntry.type == DiaryEntryType.manual,
                        createdAt: diaryEntry.createdAt,
                        entry: diaryEntry.entry,
                        onPressed: () => _openDetailsScreen(context, diaryEntry.id),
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
