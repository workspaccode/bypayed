/// Shared salary calculation utilities used across features.
///
/// Computes net income, free balance after deductions,
/// and daily spending allowance.
class SalaryCalculatorService {
  /// Calculates net income after deductions.
  ///
  /// [grossIncome] — Total income from all sources.
  /// [deductions] — List of deduction amounts (taxes, insurance, etc.).
  double calculateNetIncome(double grossIncome, List<double> deductions) {
    final totalDeductions = deductions.fold(0.0, (sum, d) => sum + d);
    return grossIncome - totalDeductions;
  }

  /// Calculates free balance after mandatory expenses.
  ///
  /// Flow: salary → debts → fixed supplies → goal allocations → free
  double calculateFreeBalance({
    required double netIncome,
    required double totalDebts,
    required double totalFixedSupplies,
    required double totalGoalAllocations,
  }) {
    return netIncome - totalDebts - totalFixedSupplies - totalGoalAllocations;
  }

  /// Calculates daily spending allowance for the rest of the month.
  ///
  /// [remainingBudget] — What's left from the monthly budget.
  /// [remainingDays] — Days left in the current month.
  double calculateDailyAllowance(double remainingBudget, int remainingDays) {
    if (remainingDays <= 0) return 0;
    return remainingBudget / remainingDays;
  }

  /// Calculates how many months earlier a debt will be paid off
  /// with an extra monthly payment.
  ///
  /// Returns the number of months saved.
  int calculateEarlyPayoffMonths({
    required double remainingAmount,
    required double monthlyPayment,
    required double extraPayment,
    double interestRate = 0.0,
  }) {
    if (monthlyPayment <= 0) return 0;

    final monthlyRate = interestRate / 100 / 12;

    // Months without extra
    int monthsWithout = _calculateMonths(
      remainingAmount,
      monthlyPayment,
      monthlyRate,
    );

    // Months with extra
    int monthsWith = _calculateMonths(
      remainingAmount,
      monthlyPayment + extraPayment,
      monthlyRate,
    );

    return monthsWithout - monthsWith;
  }

  int _calculateMonths(
    double principal,
    double payment,
    double monthlyRate,
  ) {
    if (payment <= 0) return 999; // Infinite
    if (monthlyRate == 0) {
      return (principal / payment).ceil();
    }

    double remaining = principal;
    int months = 0;
    while (remaining > 0 && months < 600) {
      remaining = remaining * (1 + monthlyRate) - payment;
      months++;
    }
    return months;
  }

  /// Calculates estimated time to reach a goal at the current contribution rate.
  ///
  /// Returns the number of months.
  int estimateGoalCompletion({
    required double targetAmount,
    required double currentAmount,
    required double monthlyContribution,
  }) {
    if (monthlyContribution <= 0) return -1; // Never
    final remaining = targetAmount - currentAmount;
    if (remaining <= 0) return 0; // Already reached
    return (remaining / monthlyContribution).ceil();
  }
}
