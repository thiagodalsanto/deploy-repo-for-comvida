import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/faq/faq_details/faq_details.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/repositories/repositories.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_tracking_app/utils/utils.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FaqDetailsPage extends StatelessWidget {
  const FaqDetailsPage({
    required this.faqId,
    super.key,
  });

  final String faqId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FaqDetailsCubit(
        bable2Repository: context.read<Bable2Repository>(),
      )..fetchData(faqId),
      child: const FaqDetailsView(),
    );
  }
}

class FaqDetailsView extends StatelessWidget {
  const FaqDetailsView({super.key});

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
                BlocConsumer<FaqDetailsCubit, FaqDetailsState>(
                  listener: (context, state) {
                    if (state is FaqDetailsError) {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text(l10n.errorUnknown),
                            backgroundColor: theme.colorScheme.error,
                          ),
                        );

                      Navigator.of(context).maybePop();
                    }
                  },
                  builder: (context, state) {
                    if (state is FaqDetailsLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is FaqDetailsLoaded) {
                      final faq = state.data!;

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
                              Text(
                                faq.question,
                                style: theme.textTheme.titleLarge,
                              ),
                              const SizedBox(height: 8),
                              MarkdownPreview(
                                data: faq.answer,
                                apiEndpoint: context
                                    .read<EnvironmentRepository>()
                                    .apiEndpoint,
                                onTapLink: (text, href, title) =>
                                    openMarkdownLink(context, href),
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
    );
  }
}
