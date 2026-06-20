import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/goals/domain/entities/goal_contribution_entity.dart';

class GoalContributionModel {
  final int id;
  final int goalId;
  final double amount;
  final DateTime date;
  final String source;

  const GoalContributionModel({
    required this.id,
    required this.goalId,
    required this.amount,
    required this.date,
    required this.source,
  });

  factory GoalContributionModel.fromDrift(GoalContributionsTableData data) {
    return GoalContributionModel(
      id: data.id,
      goalId: data.goalId,
      amount: data.amount,
      date: data.date,
      source: data.source,
    );
  }

  GoalContributionEntity toEntity() {
    return GoalContributionEntity(
      id: id,
      goalId: goalId,
      amount: amount,
      date: date,
      source: source,
    );
  }

  factory GoalContributionModel.fromEntity(GoalContributionEntity entity) {
    return GoalContributionModel(
      id: entity.id,
      goalId: entity.goalId,
      amount: entity.amount,
      date: entity.date,
      source: entity.source,
    );
  }
}
