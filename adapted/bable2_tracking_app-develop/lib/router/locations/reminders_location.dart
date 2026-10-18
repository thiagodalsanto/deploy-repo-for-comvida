import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/home/home.dart';
import 'package:bable2_tracking_app/features/reminders/reminders.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RemindersLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
    '/${RouterRoutes.remindersBasePath}/create',
    '/${RouterRoutes.remindersBasePath}/:reminderId',
    '/${RouterRoutes.remindersBasePath}/:reminderId/edit',
  ];

  @override
  Widget builder(BuildContext context, Widget navigator) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              RemindersListBloc(bable2Repository: context.read<Bable2Repository>())
                ..add(RemindersListFetchEvent()),
        ),
        BlocProvider(
          create: (context) => RemindersDetailsCubit(bable2Repository: context.read<Bable2Repository>()),
        ),
      ],
      child: navigator,
    );
  }

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('reminders'),
        type: BeamPageType.cupertino,
        child: HomePage(initialTab: HomeTabs.reminders),
      ),
    ];

    if (state.uri.pathSegments.contains('create')) {
      pages.add(
        const BeamPage(
          key: ValueKey('reminder-create'),
          type: BeamPageType.cupertino,
          child: RemindersCreateEditPage(),
        ),
      );
    }

    final reminderId = state.pathParameters['reminderId'];
    if (reminderId != null) {
      pages.add(
        BeamPage(
          key: ValueKey('reminder-$reminderId-details'),
          type: BeamPageType.cupertino,
          child: RemindersDetailsPage(reminderId: reminderId),
        ),
      );

      if (state.uri.pathSegments.contains('edit')) {
        pages.add(
          BeamPage(
            key: ValueKey('reminder-$reminderId-edit'),
            type: BeamPageType.cupertino,
            child: RemindersCreateEditPage(reminderId: reminderId),
          ),
        );
      }
    }

    return pages;
  }
}
