import 'package:azlistview/azlistview.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/glossary/glossary_details/glossary_details.dart';
import 'package:bable2_tracking_app/features/glossary/glossary_list/bloc/glossary_list_bloc.dart';
import 'package:bable2_tracking_app/features/glossary/glossary_list/models/models.dart';
import 'package:bable2_tracking_app/features/glossary/glossary_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class GlossaryListPage extends StatelessWidget {
  const GlossaryListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GlossaryListBloc(
        bable2Repository: context.read<Bable2Repository>(),
      )..add(GlossaryListFetchEvent()),
      child: GlossaryListView(),
    );
  }
}

class GlossaryListView extends StatelessWidget {
  GlossaryListView({super.key});

  final List<GlossarySummarySuspensionBean> _glossary = [];

  void _openDetailsScreen(BuildContext context, String glossaryId) {
    showGlossaryDetailsDialog(context, glossaryId);
  }

  void _handleList(List<GlossarySummarySuspensionBean> list) {
    if (list.isEmpty) return;
    for (var i = 0, length = list.length; i < length; i++) {
      final tag = list[i].term.substring(0, 1).toUpperCase();
      if (RegExp('[A-Z]').hasMatch(tag)) {
        list[i].tagIndex = tag;
      } else {
        list[i].tagIndex = '#';
      }
    }

    // A-Z sort.
    SuspensionUtil.sortListBySuspensionTag(_glossary);

    // show sus tag.
    SuspensionUtil.setShowSuspensionStatus(_glossary);
  }

  Widget _buildSusWidget(String susTag) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      height: 38,
      width: double.infinity,
      alignment: Alignment.centerLeft,
      child: Row(
        children: <Widget>[
          Text(
            susTag,
            textScaleFactor: 1.2,
          ),
          const Expanded(
            child: Divider(
              height: 0,
              indent: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListItem(
    BuildContext context,
    GlossarySummarySuspensionBean model,
  ) {
    final susTag = model.getSuspensionTag();
    return Column(
      children: <Widget>[
        Offstage(
          offstage: model.isShowSuspension != true,
          child: _buildSusWidget(susTag),
        ),
        GlossaryCard(
          term: model.term,
          onPressed: () => _openDetailsScreen(
            context,
            model.id,
          ),
        ),
      ],
    );
  }

  Decoration getIndexBarDecoration(Color color) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.grey[300]!, width: .5),
    );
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
                  title: l10n.glossaryTitle,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 16,
                    left: 16,
                    right: 16,
                  ),
                  child: FormBuilderTextField(
                    name: 'glossary_filter_term',
                    decoration: InputDecoration(
                      labelText: l10n.glossaryFilterByTermLabel,
                    ),
                    keyboardType: TextInputType.text,
                    onChanged: (value) => context
                        .read<GlossaryListBloc>()
                        .add(GlossaryListFilterEvent(term: value)),
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () {
                      final glossaryListBloc = context.read<GlossaryListBloc>()
                        ..add(GlossaryListRefreshEvent());

                      return glossaryListBloc.stream.firstWhere(
                        (element) => element is! GlossaryListRefreshing,
                      );
                    },
                    child: BlocConsumer<GlossaryListBloc, GlossaryListState>(
                      listener: (context, state) {
                        if (state is GlossaryListError) {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(l10n.errorUnknown),
                                backgroundColor: theme.colorScheme.error,
                              ),
                            );
                        }
                      },
                      buildWhen: (previous, current) =>
                          current is GlossaryListLoaded ||
                          current is GlossaryListLoading,
                      builder: (context, state) {
                        if (state is GlossaryListLoaded) {
                          _glossary
                            ..clear()
                            ..addAll(
                              state.data.map(
                                GlossarySummarySuspensionBean
                                    .fromGlossarySummary,
                              ),
                            );
                          _handleList(_glossary);

                          return AzListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.only(
                              bottom: 16,
                              left: 16,
                              right: 38,
                            ),
                            data: _glossary,
                            itemCount: _glossary.length,
                            itemBuilder: (context, index) {
                              final model = _glossary.elementAt(index);
                              return _buildListItem(context, model);
                            },
                            indexBarData:
                                SuspensionUtil.getTagIndexList(_glossary),
                            indexBarMargin: const EdgeInsets.all(8),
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
