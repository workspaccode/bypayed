import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/goals/domain/entities/goal_contribution_entity.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';

abstract class GoalLocalDatasource {
  Stream<List<GoalsTableData>> watchAllGoals();
  Future<List<GoalsTableData>> getActiveGoals();
  Future<List<GoalsTableData>> getAllGoals();
  Future<GoalsTableData?> getGoalById(int id);
  Future<int> addGoal(GoalEntity goal);
  Future<void> updateGoal(GoalEntity goal);
  Future<void> deleteGoal(int id);
  Future<int> addGoalContribution(GoalContributionEntity contribution);
  Future<List<GoalContributionsTableData>> getContributions(int goalId);
  Future<void> updateGoalAmount(int goalId, double newAmount);
}
