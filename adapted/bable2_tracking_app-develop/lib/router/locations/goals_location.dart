import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/goals/goals.dart';
import 'package:bable2_tracking_app/features/home/home.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoalsLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
    '/${RouterRoutes.goalsBasePath}/create',
    '/${RouterRoutes.goalsBasePath}/:goalId',
    '/${RouterRoutes.goalsBasePath}/:goalId/edit',
    '/${RouterRoutes.goalsBasePath}/:goalId/motivations',
    '/${RouterRoutes.goalsBasePath}/:goalId/motivations/create',
    '/${RouterRoutes.goalsBasePath}/:goalId/motivations/:motivationId/edit',
    '/${RouterRoutes.goalsBasePath}/:goalId/steps/create',
    '/${RouterRoutes.goalsBasePath}/:goalId/steps/:stepId/edit',
  ];

  @override
  Widget builder(BuildContext context, Widget navigator) {
    // ?status=active abre a lista já filtrando pelas metas ativas
    // (não concluídas) e ?status=achieved pelas atingidas, ex.:
    // cards "Metas ativas" / "Metas atingidas" do Progresso.
    final status = state.uri.queryParameters['status'];

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GoalsListBloc(
            bable2Repository: context.read<Bable2Repository>(),
            initialOnlyAchieved: status == 'active'
                ? false
                : status == 'achieved'
                ? true
                : null,
          )..add(GoalsListFetchEvent()),
        ),
        BlocProvider(
          create: (context) => GoalsDetailsCubit(
            bable2Repository: context.read<Bable2Repository>(),
          ),
        ),
        BlocProvider(
          create: (context) => GoalsMotivationsListBloc(
            bable2Repository: context.read<Bable2Repository>(),
          ),
        ),
        BlocProvider(
          create: (context) => GoalsMotivationsDetailsCubit(
            bable2Repository: context.read<Bable2Repository>(),
          ),
        ),
        BlocProvider(
          create: (context) => GoalsStepsListBloc(
            bable2Repository: context.read<Bable2Repository>(),
          ),
        ),
        BlocProvider(
          create: (context) => GoalsStepsDetailsCubit(
            bable2Repository: context.read<Bable2Repository>(),
          ),
        ),
      ],
      child: navigator,
    );
  }

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('goals'),
        type: BeamPageType.cupertino,
        child: HomePage(initialTab: HomeTabs.goals),
      ),
    ];

    final goalId = state.pathParameters['goalId'];
    if (goalId != null) {
      if (state.uri.pathSegments.contains('motivations')) {
        pages.add(
          BeamPage(
            key: ValueKey('goal-$goalId-motivations'),
            type: BeamPageType.cupertino,
            child: GoalsDetailsTabPage(
              goalId: goalId,
              initialTab: GoalsDetailsTabs.motivations,
            ),
          ),
        );

        if (state.uri.pathSegments.contains('create')) {
          pages.add(
            BeamPage(
              key: ValueKey('goal-$goalId-motivation-create'),
              type: BeamPageType.cupertino,
              child: GoalsMotivationsCreateEditPage(goalId: goalId),
            ),
          );
        }

        final motivationId = state.pathParameters['motivationId'];
        if (motivationId != null) {
          pages.add(
            BeamPage(
              key: ValueKey('goal-$goalId-motivation-$motivationId-details'),
              type: BeamPageType.cupertino,
              child: GoalsMotivationsDetailsPage(
                goalId: goalId,
                motivationId: motivationId,
              ),
            ),
          );

          if (state.uri.pathSegments.contains('edit')) {
            pages.add(
              BeamPage(
                key: ValueKey('goal-$goalId-motivation-$motivationId-edit'),
                type: BeamPageType.cupertino,
                child: GoalsMotivationsCreateEditPage(
                  goalId: goalId,
                  motivationId: motivationId,
                ),
              ),
            );
          }
        }
      } else if (state.uri.pathSegments.contains('steps')) {
        pages.add(
          BeamPage(
            key: ValueKey('goal-$goalId-steps'),
            type: BeamPageType.cupertino,
            child: GoalsDetailsTabPage(
              goalId: goalId,
              initialTab: GoalsDetailsTabs.steps,
            ),
          ),
        );

        if (state.uri.pathSegments.contains('create')) {
          pages.add(
            BeamPage(
              key: ValueKey('goal-$goalId-step-create'),
              type: BeamPageType.cupertino,
              child: GoalsStepsCreateEditPage(goalId: goalId),
            ),
          );
        }

        final stepId = state.pathParameters['stepId'];
        if (stepId != null) {
          pages.add(
            BeamPage(
              key: ValueKey('goal-$goalId-step-$stepId-details'),
              type: BeamPageType.cupertino,
              child: GoalsStepsDetailsPage(goalId: goalId, stepId: stepId),
            ),
          );

          if (state.uri.pathSegments.contains('edit')) {
            pages.add(
              BeamPage(
                key: ValueKey('goal-$goalId-step-$stepId-edit'),
                type: BeamPageType.cupertino,
                child: GoalsStepsCreateEditPage(goalId: goalId, stepId: stepId),
              ),
            );
          }
        }
      } else {
        pages.add(
          BeamPage(
            key: ValueKey('goal-$goalId-details'),
            type: BeamPageType.cupertino,
            child: GoalsDetailsTabPage(goalId: goalId),
          ),
        );

        if (state.uri.pathSegments.contains('edit')) {
          pages.add(
            BeamPage(
              key: ValueKey('goal-$goalId-edit'),
              type: BeamPageType.cupertino,
              child: GoalsCreateEditPage(goalId: goalId),
            ),
          );
        }
      }
    } else {
      if (state.uri.pathSegments.contains('create')) {
        pages.add(
          const BeamPage(
            key: ValueKey('goal-create'),
            type: BeamPageType.cupertino,
            child: GoalsCreateEditPage(),
          ),
        );
      }
    }

    return pages;
  }
}
