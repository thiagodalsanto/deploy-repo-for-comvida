// ignore_for_file: use_build_context_synchronously

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/diary/diary_details/cubit/diary_actions_cubit.dart';
import 'package:bable2_tracking_app/features/diary/diary_details/cubit/diary_attachments_cubit.dart';
import 'package:bable2_tracking_app/features/diary/diary_details/cubit/diary_details_cubit.dart';
import 'package:bable2_tracking_app/features/diary/diary_details/widgets/widgets.dart';
import 'package:bable2_tracking_app/features/diary/diary_list/bloc/diary_list_bloc.dart';
import 'package:bable2_tracking_app/features/diary/widgets/widgets.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_tracking_app/router/router_routes.dart';
import 'package:bable2_tracking_app/theme/themes.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiaryDetailsPage extends StatelessWidget {
  const DiaryDetailsPage({required this.diaryEntryId, super.key});

  final String diaryEntryId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<DiaryDetailsCubit>(context)
            ..fetchData(diaryEntryId),
        ),
        BlocProvider(
          create: (context) => DiaryActionsCubit(
            bable2Repository: context.read<Bable2Repository>(),
          ),
        ),
        BlocProvider(
          create: (context) => DiaryAttachmentsCubit(
            diaryEntryId: diaryEntryId,
            bable2Repository: context.read<Bable2Repository>(),
          ),
        ),
      ],
      child: DiaryDetailsView(diaryEntryId: diaryEntryId),
    );
  }
}

class DiaryDetailsView extends StatefulWidget {
  const DiaryDetailsView({required this.diaryEntryId, super.key});

  final String diaryEntryId;

  @override
  State<DiaryDetailsView> createState() => _DiaryDetailsViewState();
}

class _DiaryDetailsViewState extends State<DiaryDetailsView> {
  Widget _buildExtraFields(
    DiaryEntryCategory category,
    DiaryEntryExtraFields? extraFields,
  ) {
    return extraFields?.map(
          bloodPressureMeasurement: (value) =>
              CategoryBloodPressureFields(extraFields: value),
          conquest: (value) => CategoryConquestFields(extraFields: value),
          fatigueState: (value) => CategoryFatigueFields(extraFields: value),
          feeding: (value) => CategoryFeedingFields(extraFields: value),
          goalStage: (value) => CategoryGoalStageFields(extraFields: value),
          medicationIntake: (value) =>
              CategoryMedicationFields(extraFields: value),
          motorAbility: (value) =>
              CategoryMotorAbilityFields(extraFields: value),
          recoveryProgress: (value) =>
              CategoryRecoveryProgressFields(extraFields: value),
          speakingAbility: (value) =>
              CategorySpeakingAbilityFields(extraFields: value),
          symptom: (value) => CategorySymptomsFields(extraFields: value),
          healthQuestionnaire: (value) =>
              CategoryHealthQuestionnaireFields(extraFields: value),
        ) ??
        const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentTheme = UILightTheme.diary;

    // TODO Reimplement Dark theme
    // final currentTheme =
    //     MediaQuery.of(context).platformBrightness == Brightness.light
    //         ? UILightTheme.diary
    //         : UIDarkTheme.diary;

    void onEditTap() {
      context.beamToNamed(RouterRoutes.diaryEntryEdit(widget.diaryEntryId));
    }

    void onDeleteTap() {
      showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(l10n.diaryEntryDelete),
          content: Text(l10n.diaryEntryDeleteConfirm),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).maybePop();
              },
              child: Text(l10n.labelCancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).maybePop();
                context.read<DiaryActionsCubit>().deleteEntry(
                  widget.diaryEntryId,
                );
              },
              child: Text(l10n.labelDelete),
            ),
          ],
        ),
      );
    }

    return WillPopScope(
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
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Theme.of(context).colorScheme.onSurface,
                size: 24,
              ),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
          floatingActionButton:
              BlocBuilder<DiaryDetailsCubit, DiaryDetailsState>(
                builder: (context, detailsState) {
                  return BlocBuilder<
                    DiaryAttachmentsCubit,
                    DiaryAttachmentsState
                  >(
                    builder: (context, attachmentsState) {
                      if (attachmentsState is DiaryAttachmentsLoading) {
                        return FloatingActionButton(
                          onPressed: null,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Theme.of(
                                context,
                              ).colorScheme.onPrimaryContainer,
                            ),
                          ),
                        );
                      }

                      return SpeedDial(
                        icon: Icons.more_vert,
                        activeIcon: Icons.close,
                        tooltip: l10n.labelActions,
                        children: [
                          SpeedDialChild(
                            child: Icon(Icons.delete),
                            label: l10n.labelDelete,
                            onTap: onDeleteTap,
                          ),
                          if (detailsState.data?.type == DiaryEntryType.manual)
                            SpeedDialChild(
                              child: Icon(Icons.edit),
                              label: l10n.labelEdit,
                              onTap: onEditTap,
                            ),
                        ],
                      );
                    },
                  );
                },
              ),
          body: MultiBlocListener(
            listeners: [
              BlocListener<DiaryActionsCubit, DiaryActionsState>(
                listener: (context, state) {
                  if (state is DiaryActionsError) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.errorUnknown),
                          backgroundColor: Theme.of(context).colorScheme.error,
                        ),
                      );
                  }

                  if (state is DiaryActionsDeleteSuccess) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.diaryEntryDeleteSuccessMessage),
                          backgroundColor: Colors.green[300],
                        ),
                      );

                    // Refresh the diary list
                    context.read<DiaryListBloc>().add(DiaryListFetchEvent());

                    Navigator.of(context).maybePop();
                  }
                },
              ),
              BlocListener<DiaryAttachmentsCubit, DiaryAttachmentsState>(
                listener: (context, state) {
                  if (state is DiaryAttachmentsError) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.errorUnknown),
                          backgroundColor: Theme.of(context).colorScheme.error,
                        ),
                      );
                  }

                  if (state is DiaryAttachmentsDeleted) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            l10n.diaryAttachmentDeleteSuccessMessage,
                          ),
                          backgroundColor: Colors.green[300],
                        ),
                      );

                    // Refresh the diary entry details
                    context.read<DiaryDetailsCubit>().fetchData(
                      widget.diaryEntryId,
                    );
                  }
                },
              ),
            ],
            child: SafeArea(
              child: Column(
                children: [
                  HeaderText(title: l10n.labelDetails),
                  BlocConsumer<DiaryDetailsCubit, DiaryDetailsState>(
                    listener: (context, state) {
                      if (state is DiaryDetailsError) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(l10n.errorUnknown),
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.error,
                            ),
                          );

                        Navigator.of(context).maybePop();
                      }
                    },
                    builder: (context, state) {
                      if (state is DiaryDetailsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is DiaryDetailsLoaded) {
                        final diaryEntry = state.data!;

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
                                DetailsField(
                                  title: l10n.diaryFieldCategoryLabel,
                                  child: DiaryEntryCategoryText(
                                    category: diaryEntry.category,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsField(
                                  title: l10n.fieldCreatedAtLabel,
                                  child: DateFormatText(
                                    dateTime: diaryEntry.createdAt,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ),
                                DetailsField(
                                  title: l10n.fieldUpdatedAtLabel,
                                  child: diaryEntry.updatedAt == null
                                      ? const Text('')
                                      : DateFormatText(
                                          dateTime: diaryEntry.updatedAt,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleMedium,
                                        ),
                                ),
                                _buildExtraFields(
                                  diaryEntry.category,
                                  diaryEntry.extraFields,
                                ),
                                DetailsField(
                                  title: l10n.diaryFieldNotesLabel,
                                  child: Text(
                                    diaryEntry.notes ?? '',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ),
                                if (diaryEntry.attachments != null &&
                                    diaryEntry.attachments!.isNotEmpty) ...[
                                  Text(
                                    '${l10n.diaryAttachments}:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  DiaryAttachmentsList(
                                    attachments: diaryEntry.attachments!
                                        .toList(),
                                  ),
                                ],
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
      ),
    );
  }
}
