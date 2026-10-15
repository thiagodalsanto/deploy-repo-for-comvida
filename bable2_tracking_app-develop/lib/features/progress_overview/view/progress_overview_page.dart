import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/progress_overview/cubit/progress_overview_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProgressOverviewPage extends StatelessWidget {
  const ProgressOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProgressOverviewCubit(bable2Repository: context.read<Bable2Repository>())
            ..fetchData(),
      child: const ProgressOverviewView(),
    );
  }
}

class ProgressOverviewView extends StatelessWidget {
  const ProgressOverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    Widget buildOverviewCard({
      required int value,
      required String title,
      required Color color,
      String? subtitle,
      required VoidCallback onPressed,
    }) {
      final textTheme = Theme.of(context).textTheme;

      return Card(
        color: color,
        surfaceTintColor: Colors.white,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: SizedBox(
            height: 100,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Text(
                    value.toString(),
                    style: textTheme.displayMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: textTheme.titleLarge?.copyWith(color: Colors.white)),
                        if (subtitle != null) ...[
                          const SizedBox(height: 8),
                          Text(subtitle, style: textTheme.bodyLarge?.copyWith(color: Colors.white)),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    Widget buildAchievedGoalsCard(ProgressOverview progressOverview) {
      return buildOverviewCard(
        color: const Color(0xFF005C72),
        value: progressOverview.achievedGoals,
        title: l10n.progressCardAchievedGoalsTitle(progressOverview.achievedGoals),
        subtitle: l10n.progressCardAchievedGoalsSubtitle(progressOverview.totalGoals),
        onPressed: () => context.beamToNamed(RouterRoutes.goalsList()),
      );
    }

    Widget buildActiveGoalsCard(ProgressOverview progressOverview) {
      return buildOverviewCard(
        color: const Color(0xFFED7203),
        value: progressOverview.activeGoals,
        title: l10n.progressCardActiveGoalsTitle(progressOverview.activeGoals),
        onPressed: () => context.beamToNamed(RouterRoutes.goalsList()),
      );
    }

    Widget buildRemindersCard(ProgressOverview progressOverview) {
      return buildOverviewCard(
        color: const Color(0xFF00999A),
        value: progressOverview.totalReminders,
        title: l10n.progressCardTotalRemindersTitle(progressOverview.totalReminders),
        onPressed: () => context.beamToNamed(RouterRoutes.remindersList()),
      );
    }

    Widget buildDiaryEntriesCard(ProgressOverview progressOverview) {
      return buildOverviewCard(
        color: const Color(0xFFF6A500),
        value: progressOverview.monthDiaryEntries,
        title: l10n.progressCardDiaryEntriesTitle(progressOverview.monthDiaryEntries),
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
                      IconButton(icon: Icon(Icons.refresh, color: Theme.of(context).colorScheme.primary, size: 28), onPressed: () => context.read<ProgressOverviewCubit>().fetchData()),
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
