import 'package:bypayed/features/goals/data/datasources/local/goal_local_datasource.dart';
import 'package:bypayed/features/goals/data/models/goal_contribution_model.dart';
import 'package:bypayed/features/goals/data/models/goal_model.dart';
import 'package:bypayed/features/goals/domain/entities/goal_contribution_entity.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/goals/domain/repositories/goal_repository.dart';

class GoalRepositoryImpl implements GoalRepository {
  final GoalLocalDatasource _dataSource;

  GoalRepositoryImpl(this._dataSource);

  @override
  Stream<List<GoalEntity>> watchAllGoals() {
    return _dataSource.watchAllGoals().map((list) =>
        list.map((d) => GoalModel.fromDrift(d).toEntity()).toList());
  }

  @override
  Future<List<GoalEntity>> getActiveGoals() async {
    final list = await _dataSource.getActiveGoals();
    return list.map((d) => GoalModel.fromDrift(d).toEntity()).toList();
  }

  @override
  Future<List<GoalEntity>> getAllGoals() async {
    final list = await _dataSource.getAllGoals();
    return list.map((d) => GoalModel.fromDrift(d).toEntity()).toList();
  }

  @override
  Future<GoalEntity?> getGoalById(int id) async {
    final data = await _dataSource.getGoalById(id);
    if (data == null) return null;
    return GoalModel.fromDrift(data).toEntity();
  }

  @override
  Future<int> addGoal(GoalEntity goal) {
    return _dataSource.addGoal(goal);
  }

  @override
  Future<void> updateGoal(GoalEntity goal) {
    return _dataSource.updateGoal(goal);
  }

  @override
  Future<void> deleteGoal(int id) {
    return _dataSource.deleteGoal(id);
  }

  @override
  Future<void> contributeToGoal(int goalId, double amount, String source) async {
    // 1. Add contribution record
    final contribution = GoalContributionEntity(
      id: 0,
      goalId: goalId,
      amount: amount,
      date: DateTime.now(),
      source: source,
    );
    await _dataSource.addGoalContribution(contribution);

    // 2. Fetch current goal amount and update it
    final goalData = await _dataSource.getGoalById(goalId);
    if (goalData != null) {
      final newAmt = goalData.currentAmount + amount;
      await _dataSource.updateGoalAmount(goalId, newAmt);
    }
  }

  @override
  Future<List<GoalContributionEntity>> getContributions(int goalId) async {
    final list = await _dataSource.getContributions(goalId);
    return list
        .map((d) => GoalContributionModel.fromDrift(d).toEntity())
        .toList();
  }

  @override
  Future<void> reorderPriorities(List<int> orderedGoalIds) async {
    final allGoals = await getAllGoals();
    for (int i = 0; i < orderedGoalIds.length; i++) {
      final id = orderedGoalIds[i];
      final match = allGoals.where((g) => g.id == id).toList();
      if (match.isNotEmpty) {
        final goal = match.first;
        await _dataSource.updateGoal(goal.copyWith(priority: i + 1));
      }
    }
  }
}
