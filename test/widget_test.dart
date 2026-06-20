import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/goals/domain/entities/priority_score.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';
import 'package:bypayed/features/salary_ritual/domain/services/salary_distribution_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('IncomeSourceEntity Tests', () {
    test('should copyWith correct values', () {
      final source = IncomeSourceEntity(
        id: 1,
        name: 'Salary',
        amount: 5000,
        type: IncomeType.salary,
        createdAt: DateTime(2026, 6, 1),
      );

      final updated = source.copyWith(name: 'Freelance', amount: 6000);

      expect(updated.id, 1);
      expect(updated.name, 'Freelance');
      expect(updated.amount, 6000);
      expect(updated.type, IncomeType.salary);
    });
  });

  group('DebtEntity Tests', () {
    test('should calculate progress and remaining installments correctly', () {
      final debt = DebtEntity(
        id: 1,
        name: 'Car Loan',
        totalAmount: 100000,
        remainingAmount: 60000,
        monthlyPayment: 2000,
        totalInstallments: 50,
        paidInstallments: 20,
        dueDayOfMonth: 10,
        status: DebtStatus.active,
        startDate: DateTime(2026, 1, 1),
      );

      expect(debt.progress, 0.4); // (100k - 60k) / 100k
      expect(debt.remainingInstallments, 30);
    });

    test('should return 1.0 progress if total amount is 0 or less', () {
      final debt = DebtEntity(
        id: 1,
        name: 'Zero Loan',
        totalAmount: 0,
        remainingAmount: 0,
        monthlyPayment: 100,
        totalInstallments: 10,
        paidInstallments: 10,
        dueDayOfMonth: 10,
        status: DebtStatus.completed,
        startDate: DateTime(2026, 1, 1),
      );

      expect(debt.progress, 1.0);
    });
  });

  group('BudgetEntity Tests', () {
    test('should calculate spent percentages and alert levels correctly', () {
      const budget = BudgetEntity(
        id: 1,
        monthlyLimit: 1000,
        year: 2026,
        month: 6,
        rolloverEnabled: true,
        rolloverAmount: 200,
        totalSpent: 960, // 960 / 1200 = 80%
      );

      expect(budget.effectiveLimit, 1200);
      expect(budget.percentage, 0.80);
      expect(budget.remainingAmount, 240);
      expect(budget.alertLevel, BudgetAlertLevel.yellow);
    });

    test('should classify alert levels based on spent thresholds', () {
      expect(BudgetAlertLevel.fromPercentage(0.50), BudgetAlertLevel.green);
      expect(BudgetAlertLevel.fromPercentage(0.75), BudgetAlertLevel.yellow);
      expect(BudgetAlertLevel.fromPercentage(0.95), BudgetAlertLevel.orange);
      expect(BudgetAlertLevel.fromPercentage(1.10), BudgetAlertLevel.red);
    });
  });

  group('GoalEntity Tests', () {
    test('should calculate progress percentage and remaining amount correctly', () {
      final goal = GoalEntity(
        id: 1,
        name: 'House Deposit',
        icon: '🏠',
        colorHex: '4F46E5',
        targetAmount: 50000,
        currentAmount: 20000,
        priority: 1,
        monthlyAllocation: 1000,
        type: GoalType.rent,
        status: GoalStatus.active,
        createdAt: DateTime(2026, 1, 1),
      );

      expect(goal.progressPercentage, 0.4);
      expect(goal.remainingAmount, 30000);
      expect(goal.estimatedMonthsToComplete(1000), 30);
    });
  });

  group('PriorityScore Tests', () {
    test('should calculate priority score correctly based on priority and deadline', () {
      final score = PriorityScore.calculate(
        priority: 1,
        progressPct: 0.85,
        deadline: DateTime.now().add(const Duration(days: 20)),
        remainingAmount: 5000,
      );

      expect(score, 100.0);
    });
  });

  group('SupplyEntity Tests', () {
    test('should copyWith correct values', () {
      const supply = SupplyEntity(
        id: 1,
        name: 'NetFlix',
        category: SupplyCategory.personal,
        cost: 250,
        recurrence: SupplyRecurrence.oneTime,
      );

      final updated = supply.copyWith(cost: 300, isAutoDeduct: true);

      expect(updated.cost, 300);
      expect(updated.isAutoDeduct, true);
      expect(updated.category, SupplyCategory.personal);
    });
  });

  group('SalaryDistributionService Tests', () {
    test('should calculate distribution correctly', () async {
      final service = SalaryDistributionService();
      
      final debts = [
        DebtEntity(
          id: 1,
          name: 'Loan',
          totalAmount: 1000,
          remainingAmount: 500,
          monthlyPayment: 100,
          totalInstallments: 10,
          paidInstallments: 5,
          dueDayOfMonth: 10,
          status: DebtStatus.active,
          startDate: DateTime(2026, 1, 1),
        ),
      ];

      final goals = [
        GoalEntity(
          id: 1,
          name: 'Car',
          icon: '🚗',
          colorHex: '000000',
          targetAmount: 5000,
          currentAmount: 1000,
          priority: 1,
          monthlyAllocation: 300,
          type: GoalType.custom,
          isAutoDeduct: true,
          status: GoalStatus.active,
          createdAt: DateTime(2026, 1, 1),
        ),
      ];

      final supplies = [
        const SupplyEntity(
          id: 1,
          name: 'Internet',
          category: SupplyCategory.home,
          cost: 200,
          recurrence: SupplyRecurrence.monthly,
          isAutoDeduct: true,
        ),
      ];

      final result = await service.calculate(
        totalIncome: 1000.0,
        debts: debts,
        goals: goals,
        autoDeductSupplies: supplies,
        extraSavingsBoost: 100.0,
      );

      expect(result.totalIncome, 1000.0);
      expect(result.totalDebts, 100.0);
      expect(result.totalSupplies, 200.0);
      expect(result.totalGoals, 300.0);
      expect(result.extraSavings, 100.0);
      // freeBalance = 1000 - 100 - 200 - 300 - 100 = 300
      expect(result.freeBalance, 300.0);
      expect(result.dailyBudget, isNotNull);
    });
  });
}
