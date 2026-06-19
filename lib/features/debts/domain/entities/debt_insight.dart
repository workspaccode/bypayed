/// Domain entity for smart early payoff insights of a debt.
class DebtInsight {
  final double extraPaymentAmount;
  final int monthsSaved;
  final double interestSaved;
  final DateTime newEndDate;

  const DebtInsight({
    required this.extraPaymentAmount,
    required this.monthsSaved,
    required this.interestSaved,
    required this.newEndDate,
  });
}
