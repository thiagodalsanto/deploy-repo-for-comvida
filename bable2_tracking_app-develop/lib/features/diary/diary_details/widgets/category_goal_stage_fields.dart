import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/diary/diary_details/cubit/diary_category_goals_stage_details_cubit.dart';
import 'package:bable2_tracking_app/l10n/l10n.dart';
import 'package:bable2_widgets/bable2_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryGoalStageFields extends StatelessWidget {
  const CategoryGoalStageFields({
    required this.extraFields,
    super.key,
  });

  final DiaryEntryGoalStage extraFields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return BlocProvider(
      create: (context) => DiaryCategoryGoalsStageDetailsCubit(
        bable2Repository: context.read<Bable2Repository>(),
      )..fetchData(extraFields.goalId, extraFields.goalStepId),
      child: BlocBuilder<DiaryCategoryGoalsStageDetailsCubit,
          DiaryCategoryGoalsStageDetailsState>(
        builder: (context, state) {
          if (state is DiaryCategoryGoalsStageDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DetailsField(
                title: l10n.goalsFieldGoalLabel,
                child: Text(
                  state.goalData?.goal ?? '',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              DetailsField(
                title: l10n.goalsFieldStepNumberLabel,
                child: Text(
                  state.goalStepData?.step.toString() ?? '',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              DetailsField(
                title: l10n.goalsFieldStepDescriptionLabel,
                child: Text(
                  state.goalStepData?.description ?? '',
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
