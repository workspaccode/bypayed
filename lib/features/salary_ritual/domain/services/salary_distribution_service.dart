import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';
import 'package:bypayed/features/salary_ritual/domain/entities/distribution_result.dart';

class SalaryDistributionService {
  Future<DistributionResult> calculate({
    required double totalIncome,
    required List<DebtEntity> debts,
    required List<GoalEntity> goals,
    required List<SupplyEntity> autoDeductSupplies,
    double extraSavingsBoost = 0.0,
  }) async {
    final totalDebts = debts.fold<double>(0.0, (s, d) => s + d.monthlyPayment);
    final totalSupplies = autoDeductSupplies.fold<double>(0.0, (s, sup) => s + sup.cost);
    final totalGoals = goals
        .where((g) => g.isAutoDeduct)
        .fold<double>(0.0, (s, g) => s + g.monthlyAllocation);

    final freeBalance = totalIncome - totalDebts - totalSupplies - totalGoals - extraSavingsBoost;

    final now = DateTime.now();
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    final remainingDays = (daysInMonth - now.day + 1).clamp(1, 31);
    final dailyBudget = freeBalance > 0 ? freeBalance / remainingDays : 0.0;

    return DistributionResult(
      totalIncome: totalIncome,
      totalDebts: totalDebts,
      totalSupplies: totalSupplies,
      totalGoals: totalGoals,
      extraSavings: extraSavingsBoost,
      freeBalance: freeBalance,
      dailyBudget: dailyBudget,
      debtDetails: debts,
      goalDetails: goals.where((g) => g.isAutoDeduct).toList(),
      supplyDetails: autoDeductSupplies,
    );
  }
}
