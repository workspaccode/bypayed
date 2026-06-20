import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';

class DistributionResult {
  final double totalIncome;
  final double totalDebts;
  final double totalSupplies;
  final double totalGoals;
  final double extraSavings;
  final double freeBalance;
  final double dailyBudget;
  final List<DebtEntity> debtDetails;
  final List<GoalEntity> goalDetails;
  final List<SupplyEntity> supplyDetails;

  const DistributionResult({
    required this.totalIncome,
    required this.totalDebts,
    required this.totalSupplies,
    required this.totalGoals,
    required this.extraSavings,
    required this.freeBalance,
    required this.dailyBudget,
    required this.debtDetails,
    required this.goalDetails,
    required this.supplyDetails,
  });
}
