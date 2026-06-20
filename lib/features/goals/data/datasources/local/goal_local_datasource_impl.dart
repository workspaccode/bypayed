import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/goals/domain/entities/goal_contribution_entity.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:drift/drift.dart';
import 'goal_local_datasource.dart';

class GoalLocalDatasourceImpl implements GoalLocalDatasource {
  final AppDatabase _db;

  GoalLocalDatasourceImpl(this._db);

  @override
  Stream<List<GoalsTableData>> watchAllGoals() {
    return _db.watchAllGoals();
  }

  @override
  Future<List<GoalsTableData>> getActiveGoals() {
    return _db.getActiveGoals();
  }

  @override
  Future<List<GoalsTableData>> getAllGoals() {
    return _db.getAllGoals();
  }

  @override
  Future<GoalsTableData?> getGoalById(int id) async {
    final query = _db.select(_db.goalsTable)..where((t) => t.id.equals(id));
    return query.getSingleOrNull();
  }

  @override
  Future<int> addGoal(GoalEntity goal) {
    return _db.addGoal(
      GoalsTableCompanion.insert(
        name: goal.name,
        icon: goal.icon,
        colorHex: goal.colorHex,
        targetAmount: goal.targetAmount,
        currentAmount: Value(goal.currentAmount),
        priority: goal.priority,
        monthlyAllocation: Value(goal.monthlyAllocation),
        deadline: Value(goal.deadline),
        type: goal.type.name,
        isAutoDeduct: Value(goal.isAutoDeduct),
        status: Value(goal.status.name),
        createdAt: goal.createdAt,
      ),
    );
  }

  @override
  Future<void> updateGoal(GoalEntity goal) {
    return _db.updateGoal(
      GoalsTableCompanion(
        id: Value(goal.id),
        name: Value(goal.name),
        icon: Value(goal.icon),
        colorHex: Value(goal.colorHex),
        targetAmount: Value(goal.targetAmount),
        currentAmount: Value(goal.currentAmount),
        priority: Value(goal.priority),
        monthlyAllocation: Value(goal.monthlyAllocation),
        deadline: Value(goal.deadline),
        type: Value(goal.type.name),
        isAutoDeduct: Value(goal.isAutoDeduct),
        status: Value(goal.status.name),
        createdAt: Value(goal.createdAt),
      ),
    );
  }

  @override
  Future<void> deleteGoal(int id) {
    return _db.deleteGoal(id);
  }

  @override
  Future<int> addGoalContribution(GoalContributionEntity contribution) {
    return _db.addGoalContribution(
      GoalContributionsTableCompanion.insert(
        goalId: contribution.goalId,
        amount: contribution.amount,
        date: contribution.date,
        source: contribution.source,
      ),
    );
  }

  @override
  Future<List<GoalContributionsTableData>> getContributions(int goalId) {
    return _db.getContributionsForGoal(goalId);
  }

  @override
  Future<void> updateGoalAmount(int goalId, double newAmount) async {
    await (_db.update(_db.goalsTable)..where((t) => t.id.equals(goalId)))
        .write(GoalsTableCompanion(currentAmount: Value(newAmount)));
  }
}
