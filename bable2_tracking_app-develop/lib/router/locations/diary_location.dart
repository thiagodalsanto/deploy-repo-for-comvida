import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/diary/diary.dart';
import 'package:bable2_tracking_app/features/home/home.dart';
import 'package:bable2_tracking_app/router/router.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiaryLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
    '/${RouterRoutes.diaryBasePath}/create',
    '/${RouterRoutes.diaryBasePath}/:diaryEntryId',
    '/${RouterRoutes.diaryBasePath}/:diaryEntryId/edit',
  ];

  @override
  Widget builder(BuildContext context, Widget navigator) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => DiaryListBloc(
            bable2Repository: context.read<Bable2Repository>(),
          )..add(DiaryListFetchEvent()),
        ),
        BlocProvider(
          create: (context) => DiaryDetailsCubit(bable2Repository: context.read<Bable2Repository>()),
        ),
      ],
      child: navigator,
    );
  }

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = [
      const BeamPage(
        key: ValueKey('diary-entries'),
        type: BeamPageType.cupertino,
        child: HomePage(initialTab: HomeTabs.diary),
      ),
    ];

    if (state.uri.pathSegments.contains('create')) {
      pages.add(
        const BeamPage(
          key: ValueKey('diary-entry-create'),
          type: BeamPageType.cupertino,
          child: DiaryCreateEditPage(),
        ),
      );
    }

    final diaryEntryId = state.pathParameters['diaryEntryId'];
    if (diaryEntryId != null) {
      pages.add(
        BeamPage(
          key: ValueKey('diary-entry-$diaryEntryId-details'),
          type: BeamPageType.cupertino,
          child: DiaryDetailsPage(diaryEntryId: diaryEntryId),
        ),
      );

      if (state.uri.pathSegments.contains('edit')) {
        pages.add(
          BeamPage(
            key: ValueKey('diary-entry-$diaryEntryId-edit'),
            type: BeamPageType.cupertino,
            child: DiaryCreateEditPage(diaryEntryId: diaryEntryId),
          ),
        );
      }
    }

    return pages;
  }
}
