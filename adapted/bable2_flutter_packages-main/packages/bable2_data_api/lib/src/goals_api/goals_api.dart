import 'package:bable2_data_api/src/goals_api/dto/dto.dart';
import 'package:bable2_data_api/src/models/models.dart';

export 'dto/dto.dart';

abstract class GoalsApi {
  const GoalsApi();

  //#region General

  Future<PaginateResult<GoalSummary>> getGoals(
    ListGoalsOptions options,
  );

  Future<Goal> getGoal(String id);

  Future<Goal> createGoal(CreateGoal goal);

  Future<Goal> updateGoal(String id, UpdateGoal goal);

  Future<void> deleteGoal(String id);

  //#endregion

  //#region Motivations

  Future<PaginateResult<GoalMotivationSummary>> getGoalMotivations(
    String goalId,
    ListGoalMotivationsOptions options,
  );

  Future<GoalMotivation> getGoalMotivation(String goalId, String id);

  Future<GoalMotivation> createGoalMotivation(
    String goalId,
    CreateGoalMotivation goalMotivation,
  );

  Future<GoalMotivation> updateGoalMotivation(
    String goalId,
    String id,
    UpdateGoalMotivation goalMotivation,
  );

  Future<void> deleteGoalMotivation(String goalId, String id);

  //#endregion

  //#region Steps

  Future<PaginateResult<GoalStepSummary>> getGoalSteps(
    String goalId,
    ListGoalStepsOptions options,
  );

  Future<GoalStep> getGoalStep(String goalId, String id);

  Future<GoalStep> createGoalStep(
    String goalId,
    CreateGoalStep goalStep,
  );

  Future<GoalStep> updateGoalStep(
    String goalId,
    String id,
    UpdateGoalStep goalStep,
  );

  Future<void> deleteGoalStep(String goalId, String id);

  Future<void> createGoalStepDiaryEntry(
    String goalId,
    String id,
    CreateGoalStepDiaryEntry goalStepDiaryEntry,
  );

  Future<void> updateGoalNextStep(String goalId);

  Future<void> updateGoalStepUp(String goalId, String id);

  Future<void> updateGoalStepDown(String goalId, String id);

  //#endregion
}
