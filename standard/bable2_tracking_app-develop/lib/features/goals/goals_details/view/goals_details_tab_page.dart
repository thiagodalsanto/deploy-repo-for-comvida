import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals_details/goals_details.dart';
import 'package:bable2_tracking_app/features/goals/goals_list/goals_list.dart';
import 'package:bable2_tracking_app/features/goals/goals_motivations_list/view/goals_motivations_list_page.dart';
import 'package:bable2_tracking_app/features/goals/goals_steps_list/goals_steps_list.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const int goalsDetailsTabsNumber = 3;

class GoalsDetailsTabPage extends StatelessWidget {
  const GoalsDetailsTabPage({
    required this.goalId,
    super.key,
    this.initialTab = GoalsDetailsTabs.details,
  });

  final String goalId;
  final GoalsDetailsTabs initialTab;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GoalsActionsCubit(bable2Repository: context.read<Bable2Repository>()),
        ),
        BlocProvider.value(value: BlocProvider.of<GoalsDetailsCubit>(context)..fetchData(goalId)),
      ],
      child: GoalsDetailsTabView(goalId: goalId, initialTab: initialTab),
    );
  }
}

class GoalsDetailsTabView extends StatefulWidget {
  const GoalsDetailsTabView({required this.goalId, required this.initialTab, super.key});

  final String goalId;
  final GoalsDetailsTabs initialTab;

  @override
  State<GoalsDetailsTabView> createState() => _GoalsDetailsTabViewState();
}

class _GoalsDetailsTabViewState extends State<GoalsDetailsTabView> with TickerProviderStateMixin {
  late final TabController _tabController;

  late int _currentTabIndex;

  @override
  void initState() {
    _currentTabIndex = widget.initialTab.index;

    _tabController =
        TabController(length: goalsDetailsTabsNumber, initialIndex: widget.initialTab.index, vsync: this)
          ..addListener(() {
            setState(() {
              _currentTabIndex = _tabController.index;
            });
          });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentTheme = UILightTheme.goals;

    // TODO Reimplement Dark theme
    // final currentTheme =
    //     MediaQuery.of(context).platformBrightness == Brightness.light
    //         ? UILightTheme.goals
    //         : UIDarkTheme.goals;

    final detailsTabs = [
      Tab(icon: const Icon(Icons.text_fields), text: l10n.goalsTabDetails),
      Tab(icon: const Icon(Icons.celebration), text: l10n.goalsTabMotivations),
      Tab(icon: const Icon(Icons.directions_walk), text: l10n.goalsTabSteps),
    ];
    assert(
      detailsTabs.length == goalsDetailsTabsNumber,
      'goalsDetailsTabsNumber is not equal to detailsTabs.length',
    );

    final detailsTabViews = [
      const GoalsDetailsPage(),
      GoalsMotivationsListPage(goalId: widget.goalId),
      GoalsStepsListPage(goalId: widget.goalId),
    ];

    void onCreateMotivationTap() {
      context.beamToNamed(RouterRoutes.goalMotivationCreate(widget.goalId));
    }

    void onCreateStepTap() {
      context.beamToNamed(RouterRoutes.goalStepCreate(widget.goalId));
    }

    void onNextStep() {
      final hasNextStep = context.read<GoalsDetailsCubit>().state.data?.hasNextStep;

      if (hasNextStep == null || hasNextStep == false) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(l10n.goalsNoNextStep),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        return;
      }

      showDialog<void>(
        context: context,
        builder: (_) => Theme(
          data: currentTheme,
          child: AlertDialog(
  title: Text(l10n.goalsNextStep),
  content: Text(l10n.goalsNextStepConfirm),
  actions: [
  TextButton(onPressed: () { Navigator.of(context).maybePop(); }, child: Text(l10n.labelCancel)),
  TextButton(onPressed: () { Navigator.of(context).maybePop(); context.read<GoalsActionsCubit>().nextStep(widget.goalId); }, child: Text(l10n.labelConfirm)),
],
),
        ),
      );
    }

    void onEditTap() {
      context.beamToNamed(RouterRoutes.goalEdit(widget.goalId));
    }

    void onDeleteTap() {
      showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
  title: Text(l10n.goalsDelete),
  content: Text(l10n.goalsDeleteConfirm),
  actions: [
  TextButton(onPressed: () { Navigator.of(context).maybePop(); }, child: Text(l10n.labelCancel)),
  TextButton(onPressed: () { Navigator.of(context).maybePop(); context.read<GoalsActionsCubit>().deleteGoal(widget.goalId); }, child: Text(l10n.labelDelete)),
],
),
      );
    }

    final actionItems = <SpeedDialChild>[
      if (_currentTabIndex == GoalsDetailsTabs.details.index) ...[
        SpeedDialChild(
  child: Icon(Icons.delete),
  label: l10n.goalsDelete,
  onTap: onDeleteTap,
),
        SpeedDialChild(
  child: Icon(Icons.edit),
  label: l10n.goalsEdit,
  onTap: onEditTap,
),
      ],
      if (_currentTabIndex == GoalsDetailsTabs.steps.index) ...[
        SpeedDialChild(
  child: Icon(Icons.done),
  label: l10n.goalsNextStep,
  onTap: onNextStep,
),
        SpeedDialChild(
  child: Icon(Icons.directions_walk),
  label: l10n.goalsAddStep,
  onTap: onCreateStepTap,
),
      ],
      if (_currentTabIndex == GoalsDetailsTabs.motivations.index)
        SpeedDialChild(
  child: Icon(Icons.celebration),
  label: l10n.goalsAddMotivation,
  onTap: onCreateMotivationTap,
),
    ];

    return BlocListener<GoalsActionsCubit, GoalsActionsState>(
      listener: (context, state) {
        if (state is GoalsActionsError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(l10n.errorUnknown),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
        }

        if (state is GoalsActionsDeleteSuccess) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(l10n.goalsDeleteSuccessMessage),
                backgroundColor: Colors.green[300],
              ),
            );

          // Refresh the goals list
          context.read<GoalsListBloc>().add(GoalsListFetchEvent());

          Navigator.of(context).maybePop();
        }

        if (state is GoalsActionsNextStepSuccess) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(l10n.goalsNextStepSuccessMessage),
                backgroundColor: Colors.green[300],
              ),
            );

          // Refresh the goal details
          context.read<GoalsDetailsCubit>().fetchData(widget.goalId);

          // Refresh the goal's steps list
          context.read<GoalsStepsListBloc>().add(GoalsStepsListFetchEvent(goalId: widget.goalId));
        }
      },
      child: WillPopScope(
        onWillPop: () async {
          context.beamBack();
          return false;
        },
        child: Theme(
          data: currentTheme,
          child: Scaffold(
            appBar: AppBar(
              title: GestureDetector(
                onTap: () => Navigator.of(context).maybePop(),
                child: Text(l10n.labelPrevious),
              ),
              centerTitle: false,
              leading: IconButton(icon: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.onSurface, size: 24), onPressed: () => Navigator.of(context).maybePop()),
              bottom: TabBar(controller: _tabController, tabs: detailsTabs),
            ),
            floatingActionButton: SpeedDial(
  icon: Icons.more_vert,
  activeIcon: Icons.close,
  tooltip: l10n.labelActions,
  children: actionItems,
),
            body: TabBarView(controller: _tabController, children: detailsTabViews),
          ),
        ),
      ),
    );
  }
}
