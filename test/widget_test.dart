import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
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
}
