import 'package:bable2_tracking_app/features/goals/goals_details/cubit/goals_details_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoalsDetailsPage extends StatefulWidget {
  const GoalsDetailsPage({
    super.key,
  });

  @override
  State<GoalsDetailsPage> createState() => _GoalsDetailsPageState();
}

class _GoalsDetailsPageState extends State<GoalsDetailsPage>
    with AutomaticKeepAliveClientMixin<GoalsDetailsPage> {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final l10n = context.l10n;

    return SafeArea(
      child: Column(
        children: [
          HeaderText(
            title: l10n.labelDetails,
          ),
          BlocConsumer<GoalsDetailsCubit, GoalsDetailsState>(
            listener: (context, state) {
              if (state is GoalsDetailsError) {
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
              if (state is GoalsDetailsLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is GoalsDetailsLoaded) {
                final goal = state.data!;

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
                          title: l10n.goalsFieldGoalLabel,
                          child: Text(
                            goal.goal,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        DetailsField(
                          title: l10n.fieldCreatedAtLabel,
                          child: DateFormatText(
                            dateTime: goal.createdAt,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        DetailsField(
                          title: l10n.fieldUpdatedAtLabel,
                          child: goal.updatedAt == null
                              ? const Text('')
                              : DateFormatText(
                                  dateTime: goal.updatedAt,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                        ),
                        DetailsField(
                          title: l10n.goalsFieldStartedAtLabel,
                          child: goal.startedAt == null
                              ? const Text('')
                              : DateFormatText(
                                  dateTime: goal.startedAt,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                        ),
                        DetailsField(
                          title: l10n.goalsFieldFinishedAtLabel,
                          child: goal.finishedAt == null
                              ? const Text('')
                              : DateFormatText(
                                  dateTime: goal.finishedAt,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                        ),
                        DetailsField(
                          title: l10n.goalsFieldCurrentStep,
                          child: goal.currentStep == null
                              ? Text(
                                  l10n.labelNotApplicable,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                )
                              : Text(
                                  goal.currentStep.toString(),
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                        ),
                        DetailsField(
                          title: l10n.goalsFieldFinishedSteps,
                          child: Text(
                            l10n.labelCurrentOfN(
                              goal.achievedSteps ?? 0,
                              goal.totalSteps ?? 0,
                            ),
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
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
    );
  }
}
