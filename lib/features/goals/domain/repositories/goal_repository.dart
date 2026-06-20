import 'package:bypayed/features/goals/domain/entities/goal_contribution_entity.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';

abstract class GoalRepository {
  Stream<List<GoalEntity>> watchAllGoals();
  Future<List<GoalEntity>> getActiveGoals();
  Future<List<GoalEntity>> getAllGoals();
  Future<GoalEntity?> getGoalById(int id);
  Future<int> addGoal(GoalEntity goal);
  Future<void> updateGoal(GoalEntity goal);
  Future<void> deleteGoal(int id);
  Future<void> contributeToGoal(int goalId, double amount, String source);
  Future<List<GoalContributionEntity>> getContributions(int goalId);
  Future<void> reorderPriorities(List<int> orderedGoalIds);
}
