import 'dart:collection';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/faq/faq_list/bloc/faq_list_bloc.dart';
import 'package:bable2_tracking_app/features/faq/faq_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FaqListPage extends StatelessWidget {
  const FaqListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FaqListBloc(
        bable2Repository: context.read<Bable2Repository>(),
      )..add(FaqListFetchMoreEvent()),
      child: FaqListView(),
    );
  }
}

class FaqListView extends StatelessWidget {
  FaqListView({super.key});

  final LinkedHashSet<FaqSummary> _faq = LinkedHashSet();
  final ScrollController _scrollController = ScrollController();

  void _openDetailsScreen(BuildContext context, String faqId) {
    context.beamToNamed(RouterRoutes.faqDetails(faqId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = UILightTheme.faq;

    return WillPopScope(
      onWillPop: () async {
        context.beamBack();
        return false;
      },
      child: Theme(
        data: theme,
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
                  title: l10n.faqTitle,
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () {
                      final faqListBloc = context.read<FaqListBloc>()
                        ..add(FaqListRefreshEvent());

                      return faqListBloc.stream.firstWhere(
                        (element) => element is! FaqListRefreshing,
                      );
                    },
                    child: BlocConsumer<FaqListBloc, FaqListState>(
                      listener: (context, state) {
                        if (state is FaqListError) {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(l10n.errorUnknown),
                                backgroundColor: theme.colorScheme.error,
                              ),
                            );
                        }

                        if (state is FaqListLoading ||
                            state is FaqListRefreshing) {
                          _faq.clear();
                        }
                      },
                      buildWhen: (previous, current) =>
                          current is FaqListLoaded || current is FaqListLoading,
                      builder: (context, state) {
                        if (state is FaqListLoaded) {
                          _faq.addAll(state.data);

                          return ListView.separated(
                            controller: _scrollController
                              ..addListener(() {
                                if (listIsBottom(_scrollController)) {
                                  context
                                      .read<FaqListBloc>()
                                      .add(FaqListFetchMoreEvent());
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
                            itemCount: _faq.length,
                            itemBuilder: (context, index) {
                              final faq = _faq.elementAt(index);

                              return FaqCard(
                                question: faq.question,
                                onPressed: () => _openDetailsScreen(
                                  context,
                                  faq.id,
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
      ),
    );
  }
}
