import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'rest_goals_api.g.dart';

@RestApi()
abstract class RestGoalsApi extends GoalsApi {
  factory RestGoalsApi(Dio dio, {required String baseUrl}) = _RestGoalsApi;

  //#region General

  @override
  @GET('/goals')
  Future<PaginateResult<GoalSummary>> getGoals(
    @Queries() ListGoalsOptions options,
  );

  @override
  @GET('/goals/{id}')
  Future<Goal> getGoal(@Path() String id);

  @override
  @POST('/goals')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Goal> createGoal(@Body() CreateGoal goal);

  @override
  @PUT('/goals/{id}')
  @Headers(<String, dynamic>{
    'Content-Type': 'application/json',
  })
  Future<Goal> updateGoal(@Path() String id, @Body() UpdateGoal goal);

  @override
  @DELETE('/goals/{id}')
  Future<void> deleteGoal(@Path() String id);

  //#endregion

  //#region Motivations

  @override
  @GET('/goals/{goalId}/motivations')
  Future<PaginateResult<GoalMotivationSummary>> getGoalMotivations(
    @Path() String goalId,
    @Queries() ListGoalMotivationsOptions options,
  );

  @override
  @GET('/goals/{goalId}/motivations/{id}')
  Future<GoalMotivation> getGoalMotivation(
    @Path() String goalId,
    @Path() String id,
  );

  @override
  @POST('/goals/{goalId}/motivations')
  Future<GoalMotivation> createGoalMotivation(
    @Path() String goalId,
    @Body() CreateGoalMotivation goalMotivation,
  );

  @override
  @PUT('/goals/{goalId}/motivations/{id}')
  Future<GoalMotivation> updateGoalMotivation(
    @Path() String goalId,
    @Path() String id,
    @Body() UpdateGoalMotivation goalMotivation,
  );

  @override
  @DELETE('/goals/{goalId}/motivations/{id}')
  Future<void> deleteGoalMotivation(@Path() String goalId, @Path() String id);

  //#endregion

  //#region Steps

  @override
  @GET('/goals/{goalId}/steps')
  Future<PaginateResult<GoalStepSummary>> getGoalSteps(
    @Path() String goalId,
    @Queries() ListGoalStepsOptions options,
  );

  @override
  @GET('/goals/{goalId}/steps/{id}')
  Future<GoalStep> getGoalStep(@Path() String goalId, @Path() String id);

  @override
  @POST('/goals/{goalId}/steps')
  Future<GoalStep> createGoalStep(
    @Path() String goalId,
    @Body() CreateGoalStep goalStep,
  );

  @override
  @PUT('/goals/{goalId}/steps/{id}')
  Future<GoalStep> updateGoalStep(
    @Path() String goalId,
    @Path() String id,
    @Body() UpdateGoalStep goalStep,
  );

  @override
  @DELETE('/goals/{goalId}/steps/{id}')
  Future<void> deleteGoalStep(@Path() String goalId, @Path() String id);

  @override
  @POST('/goals/{goalId}/steps/{id}/diary-entry')
  Future<void> createGoalStepDiaryEntry(
    @Path() String goalId,
    @Path() String id,
    @Body() CreateGoalStepDiaryEntry goalStepDiaryEntry,
  );

  @override
  @PATCH('/goals/{goalId}/steps/next')
  Future<void> updateGoalNextStep(@Path() String goalId);

  @override
  @PATCH('/goals/{goalId}/steps/{id}/step-up')
  Future<void> updateGoalStepUp(@Path() String goalId, @Path() String id);

  @override
  @PATCH('/goals/{goalId}/steps/{id}/step-down')
  Future<void> updateGoalStepDown(@Path() String goalId, @Path() String id);

  //#endregion
}
