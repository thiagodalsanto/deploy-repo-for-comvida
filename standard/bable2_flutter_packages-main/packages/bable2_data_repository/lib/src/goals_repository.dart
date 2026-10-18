import 'package:bable2_data_api/bable2_data_api.dart';

class GoalsRepository {
  const GoalsRepository({
    required GoalsApi goalsApi,
  }) : _goalsApi = goalsApi;

  final GoalsApi _goalsApi;

  //#region General

  Future<PaginateResult<GoalSummary>> getGoals(
    ListGoalsOptions options,
  ) =>
      _goalsApi.getGoals(options);

  Future<Goal> getGoal(String id) => _goalsApi.getGoal(id);

  Future<Goal> createGoal(CreateGoal goal) => _goalsApi.createGoal(goal);

  Future<Goal> updateGoal(String id, UpdateGoal goal) =>
      _goalsApi.updateGoal(id, goal);

  Future<void> deleteGoal(String id) => _goalsApi.deleteGoal(id);

  //#endregion

  //#region Motivations

  Future<PaginateResult<GoalMotivationSummary>> getGoalMotivations(
    String goalId,
    ListGoalMotivationsOptions options,
  ) =>
      _goalsApi.getGoalMotivations(goalId, options);

  Future<GoalMotivation> getGoalMotivation(String goalId, String id) =>
      _goalsApi.getGoalMotivation(goalId, id);

  Future<GoalMotivation> createGoalMotivation(
    String goalId,
    CreateGoalMotivation goalMotivation,
  ) =>
      _goalsApi.createGoalMotivation(goalId, goalMotivation);

  Future<GoalMotivation> updateGoalMotivation(
    String goalId,
    String id,
    UpdateGoalMotivation goalMotivation,
  ) =>
      _goalsApi.updateGoalMotivation(goalId, id, goalMotivation);

  Future<void> deleteGoalMotivation(String goalId, String id) =>
      _goalsApi.deleteGoalMotivation(goalId, id);

  //#endregion

  //#region Steps

  Future<PaginateResult<GoalStepSummary>> getGoalSteps(
    String goalId,
    ListGoalStepsOptions options,
  ) =>
      _goalsApi.getGoalSteps(goalId, options);

  Future<GoalStep> getGoalStep(String goalId, String id) =>
      _goalsApi.getGoalStep(goalId, id);

  Future<GoalStep> createGoalStep(
    String goalId,
    CreateGoalStep goalStep,
  ) =>
      _goalsApi.createGoalStep(goalId, goalStep);

  Future<GoalStep> updateGoalStep(
    String goalId,
    String id,
    UpdateGoalStep goalStep,
  ) =>
      _goalsApi.updateGoalStep(goalId, id, goalStep);

  Future<void> deleteGoalStep(String goalId, String id) =>
      _goalsApi.deleteGoalStep(goalId, id);

  Future<void> createGoalStepDiaryEntry(
    String goalId,
    String id,
    CreateGoalStepDiaryEntry goalStepDiaryEntry,
  ) =>
      _goalsApi.createGoalStepDiaryEntry(goalId, id, goalStepDiaryEntry);

  Future<void> updateGoalNextStep(String goalId) =>
      _goalsApi.updateGoalNextStep(goalId);

  Future<void> updateGoalStepUp(String goalId, String id) =>
      _goalsApi.updateGoalStepUp(goalId, id);

  Future<void> updateGoalStepDown(String goalId, String id) =>
      _goalsApi.updateGoalStepDown(goalId, id);

  //#endregion
}
