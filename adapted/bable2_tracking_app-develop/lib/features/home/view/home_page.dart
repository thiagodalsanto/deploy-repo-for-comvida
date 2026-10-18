import 'package:bable2_tracking_app/features/diary/diary.dart';
import 'package:bable2_tracking_app/features/diary/diary_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/features/goals/goals_list/goals_list.dart';
import 'package:bable2_tracking_app/features/goals/goals_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/features/home/cubit/home_cubit.dart';
import 'package:bable2_tracking_app/features/home/enums/home_tabs.dart';
import 'package:bable2_tracking_app/features/home/widgets/widgets.dart';
import 'package:bable2_tracking_app/features/progress_overview/progress_overview.dart';
import 'package:bable2_tracking_app/features/reminders/reminders.dart';
import 'package:bable2_tracking_app/features/reminders/reminders_list/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({required this.initialTab, super.key});

  final HomeTabs initialTab;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..navigateTab(initialTab),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void navigatePage(int index) {
      context.read<HomeCubit>().navigateIndex(index);
    }

    HomeAppBar buildAppBar(HomeState state) {
      if (state is HomeGoals) {
        return HomeAppBar(
          actionDialogBuilder: (_) => BlocProvider.value(
            value: BlocProvider.of<GoalsListBloc>(context),
            child: const GoalsListFiltersDialog(),
          ),
        );
      } else if (state is HomeDiary) {
        return HomeAppBar(
          actionDialogBuilder: (_) => BlocProvider.value(
            value: BlocProvider.of<DiaryListBloc>(context),
            child: const DiaryListFiltersDialog(),
          ),
        );
      } else if (state is HomeReminders) {
        return HomeAppBar(
          actionDialogBuilder: (_) => BlocProvider.value(
            value: BlocProvider.of<RemindersListBloc>(context),
            child: const RemindersListFiltersDialog(),
          ),
        );
      } else {
        return const HomeAppBar();
      }
    }

    void navigateAction(HomeState state) {
      if (state is HomeGoals) {
        context.beamToNamed(RouterRoutes.goalCreate());
      } else if (state is HomeDiary) {
        context.beamToNamed(RouterRoutes.diaryEntryCreate());
      } else if (state is HomeReminders) {
        context.beamToNamed(RouterRoutes.remindersCreate());
      }
    }

    Widget buildTab(int index) {
      switch (index) {
        case 1:
          return const GoalsListPage();
        case 2:
          return const DiaryListPage();
        case 3:
          return const RemindersListPage();
        default:
          return const ProgressOverviewPage();
      }
    }

    Widget buildContent(BuildContext context, HomeState state) {
      final scaffold = Theme(
        key: ValueKey(state.index),
        data: state.lightTheme,
        child: Scaffold(
          appBar: buildAppBar(state),
          drawer: const HomeDrawer(),
          body: SafeArea(child: buildTab(state.index)),
          floatingActionButton: state is! HomeProgress
              ? AssistiveUIButton(
                  onPressed: () => navigateAction(state),
                  label: l10n.labelAdd,
                  icon: Icons.add,
                  color: state.lightTheme.colorScheme.secondaryContainer,
                  fontColor: state.lightTheme.colorScheme.onSecondaryContainer,
                  size: const Size(140, 60),
                  iconEnabled: true,
                  elevation: 1,
                )
              : null,
          // FloatingActionButton.extended(
          //     onPressed: () => navigateAction(state),
          //     label: Text(l10n.labelAdd),
          //     icon: const Icon(Icons.add),
          //   )
          // : null,
          bottomNavigationBar: HomeNavigation(currentIndex: state.index, onTap: navigatePage),
        ),
      );

      return scaffold;
    }

    return Stack(
      children: [
        BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) => context.beamToReplacementNamed(
            state.location,
            transitionDelegate: const NoAnimationTransitionDelegate(),
          ),
          builder: (context, state) {
            return buildContent(context, state);
          },
        ),
      ],
    );
  }
}
