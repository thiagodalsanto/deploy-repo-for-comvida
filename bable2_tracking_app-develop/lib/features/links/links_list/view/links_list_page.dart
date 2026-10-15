import 'dart:collection';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/links/links_list/bloc/links_list_bloc.dart';
import 'package:bable2_tracking_app/features/links/links_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LinksListPage extends StatelessWidget {
  const LinksListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LinksListBloc(
        bable2Repository: context.read<Bable2Repository>(),
      )..add(LinksListFetchMoreEvent()),
      child: LinksListView(),
    );
  }
}

class LinksListView extends StatelessWidget {
  LinksListView({super.key});

  final LinkedHashSet<LinkSummary> _links = LinkedHashSet();
  final ScrollController _scrollController = ScrollController();

  void _openUrl(BuildContext context, String url) {
    openUrl(
      context: context,
      url: url,
      errorColor: Theme.of(context).colorScheme.error,
      errorText: context.l10n.errorCouldNotOpenExternalResource,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return WillPopScope(
      onWillPop: () async {
        context.beamBack();
        return false;
      },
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
        body: SafeArea(
          child: Column(
            children: [
              HeaderText(
                title: l10n.linksTitle,
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () {
                    final linksListBloc = context.read<LinksListBloc>()
                      ..add(LinksListRefreshEvent());

                    return linksListBloc.stream.firstWhere(
                      (element) => element is! LinksListRefreshing,
                    );
                  },
                  child: BlocConsumer<LinksListBloc, LinksListState>(
                    listener: (context, state) {
                      if (state is LinksListError) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(l10n.errorUnknown),
                              backgroundColor:
                                  Theme.of(context).colorScheme.error,
                            ),
                          );
                      }

                      if (state is LinksListLoading ||
                          state is LinksListRefreshing) {
                        _links.clear();
                      }
                    },
                    buildWhen: (previous, current) =>
                        current is LinksListLoaded ||
                        current is LinksListLoading,
                    builder: (context, state) {
                      if (state is LinksListLoaded) {
                        _links.addAll(state.data);

                        return ListView.separated(
                          controller: _scrollController
                            ..addListener(() {
                              if (listIsBottom(_scrollController)) {
                                context
                                    .read<LinksListBloc>()
                                    .add(LinksListFetchMoreEvent());
                              }
                            }),
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.only(
                            bottom: 16,
                            left: 16,
                            right: 16,
                          ),
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 8),
                          itemCount: _links.length,
                          itemBuilder: (context, index) {
                            final link = _links.elementAt(index);

                            return LinksCard(
                              title: link.title,
                              description: link.description,
                              onPressed: () => _openUrl(
                                context,
                                link.url,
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
          ),
        ),
      ),
    );
  }
}
