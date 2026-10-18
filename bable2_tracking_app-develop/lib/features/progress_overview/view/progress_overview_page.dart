import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/progress_overview/cubit/progress_overview_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProgressOverviewPage extends StatelessWidget {
  const ProgressOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProgressOverviewCubit(
        bable2Repository: context.read<Bable2Repository>(),
      )..fetchData(),
      child: const ProgressOverviewView(),
    );
  }
}

class ProgressOverviewView extends StatelessWidget {
  const ProgressOverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    Widget buildAchievedGoalsCard(ProgressOverview progressOverview) {
      return AssistiveUIOverviewCard(
        color: const Color(0xFF005C72),
        surfaceTintColor: Colors.white,
        value: progressOverview.achievedGoals,
        title: l10n.progressCardAchievedGoalsTitle(
          progressOverview.achievedGoals,
        ),
        subtitle: l10n.progressCardAchievedGoalsSubtitle(
          progressOverview.totalGoals,
        ),
        // Abre a lista de metas já filtrando pelas atingidas (concluídas).
        onPressed: () => context.beamToNamed(RouterRoutes.goalsListAchieved()),
      );
    }

    Widget buildActiveGoalsCard(ProgressOverview progressOverview) {
      return AssistiveUIOverviewCard(
        color: const Color(0xFFED7203),
        surfaceTintColor: Colors.white,
        value: progressOverview.activeGoals,
        title: l10n.progressCardActiveGoalsTitle(progressOverview.activeGoals),
        // Abre a lista de metas já filtrando pelas ativas (não concluídas).
        onPressed: () => context.beamToNamed(RouterRoutes.goalsListActive()),
      );
    }

    Widget buildRemindersCard(ProgressOverview progressOverview) {
      return AssistiveUIOverviewCard(
        color: const Color(0xFF00999A),
        surfaceTintColor: Colors.white,
        value: progressOverview.totalReminders,
        title: l10n.progressCardTotalRemindersTitle(
          progressOverview.totalReminders,
        ),
        onPressed: () => context.beamToNamed(RouterRoutes.remindersList()),
      );
    }

    Widget buildDiaryEntriesCard(ProgressOverview progressOverview) {
      return AssistiveUIOverviewCard(
        color: const Color(0xFFF6A500),
        surfaceTintColor: Colors.white,
        value: progressOverview.monthDiaryEntries,
        title: l10n.progressCardDiaryEntriesTitle(
          progressOverview.monthDiaryEntries,
        ),
        subtitle: l10n.progressCardDiaryEntriesSubtitle,
        onPressed: () => context.beamToNamed(RouterRoutes.diaryEntriesList()),
      );
    }

    return Column(
      children: [
        HeaderText(title: l10n.progressTitle),
        Expanded(
          child: BlocConsumer<ProgressOverviewCubit, ProgressOverviewState>(
            listener: (context, state) {
              if (state is ProgressOverviewError) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(l10n.errorUnknown),
                      backgroundColor: Theme.of(context).colorScheme.error,
                    ),
                  );
              }
            },
            buildWhen: (previous, current) =>
                current is ProgressOverviewLoaded ||
                current is ProgressOverviewLoading ||
                current is ProgressOverviewError,
            builder: (context, state) {
              if (state is ProgressOverviewLoaded) {
                final progressOverview = state.data;

                return ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        l10n.progressHeader,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                    const SizedBox(height: 16),
                    buildAchievedGoalsCard(progressOverview),
                    buildActiveGoalsCard(progressOverview),
                    buildDiaryEntriesCard(progressOverview),
                    buildRemindersCard(progressOverview),
                  ],
                );
              }

              if (state is ProgressOverviewError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.errorUnknown),
                      AssistiveUIIconButton(
                        onPressed: () =>
                            context.read<ProgressOverviewCubit>().fetchData(),
                        icon: Icons.refresh,
                        iconColor: Theme.of(context).colorScheme.primary,
                        color: Colors.transparent,
                        size: const Size(56, 56),
                        iconSize: 28,
                      ),
                    ],
                  ),
                );
              }

              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ],
    );
  }
}
