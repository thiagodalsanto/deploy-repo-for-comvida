import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/glossary/glossary.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_utils/bable2_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GlossaryDetailsPage extends StatelessWidget {
  const GlossaryDetailsPage({
    required this.glossaryId,
    super.key,
  });

  final String glossaryId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GlossaryDetailsCubit(
        bable2Repository: context.read<Bable2Repository>(),
        glossaryId: glossaryId,
      )..fetchData(),
      child: const GlossaryDetailsView(),
    );
  }
}

class GlossaryDetailsView extends StatefulWidget {
  const GlossaryDetailsView({super.key});

  @override
  State<GlossaryDetailsView> createState() => _GlossaryDetailsViewState();
}

class _GlossaryDetailsViewState extends State<GlossaryDetailsView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();

    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SizedBox(
      height: 300,
      child: BlocConsumer<GlossaryDetailsCubit, GlossaryDetailsState>(
        listener: (context, state) {
          if (state is GlossaryDetailsError) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(l10n.errorUnknown),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );

            Navigator.of(context).maybePop();
          }
        },
        builder: (context, state) {
          if (state is GlossaryDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is GlossaryDetailsLoaded) {
            final glossary = state.data!;

            final pages = [
              // Details
              SingleChildScrollView(
                child: Text(
                  glossary.definition,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),

              // Links
              if (glossary.externalResources.isNotEmpty)
                ListView.separated(
                  itemCount: glossary.externalResources.length,
                  itemBuilder: (context, index) {
                    final externalResource =
                        glossary.externalResources.elementAt(index);

                    return ListTile(
                      trailing: const Icon(Icons.arrow_forward_ios),
                      title: Text(externalResource.title),
                      dense: true,
                      onTap: () => openUrl(
                        context: context,
                        url: externalResource.url,
                        errorColor: Theme.of(context).colorScheme.error,
                        errorText: l10n.errorCouldNotOpenExternalResource,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                ),
            ];

            return Padding(
              padding: const EdgeInsets.only(
                top: 32,
                bottom: 8,
                left: 32,
                right: 32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    glossary.term,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      children: pages,
                    ),
                  ),
                  if (glossary.externalResources.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    if (_pageController.positions.isEmpty ||
                        _pageController.page == 1)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AssistiveUITextButton(
                            onPressed: () {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                              setState(() {});
                            },
                            label: l10n.glossaryUsefulExternalResources,
                            icon: Icons.arrow_forward_ios,
                            size: const Size(240, 56),
                            swapIconLabel: true,
                          ),
                        ],
                      )
                    else
                      Row(
                        children: [
                          AssistiveUITextButton(
                            onPressed: () {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                              setState(() {});
                            },
                            label: l10n.glossaryDefinition,
                            icon: Icons.arrow_back_ios,
                            size: const Size(200, 56),
                          ),
                        ],
                      ),
                  ],
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
