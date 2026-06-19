/// Summary model for monthly income display.
class IncomeSummary {
  /// Total from all recurring sources.
  final double totalRecurringIncome;

  /// Total from one-time/non-recurring sources this month.
  final double totalOneTimeIncome;

  /// Total deductions (taxes, insurance, etc.) — reserved for future use.
  final double totalDeductions;

  const IncomeSummary({
    required this.totalRecurringIncome,
    required this.totalOneTimeIncome,
    this.totalDeductions = 0.0,
  });

  /// Gross income (recurring + one-time).
  double get grossIncome => totalRecurringIncome + totalOneTimeIncome;

  /// Net income after deductions.
  double get netIncome => grossIncome - totalDeductions;
}
