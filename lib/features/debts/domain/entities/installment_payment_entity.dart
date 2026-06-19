/// Domain entity for an installment payment record.
class InstallmentPaymentEntity {
  final int id;
  final int debtId;
  final double amount;
  final DateTime paidDate;
  final bool isExtra;

  const InstallmentPaymentEntity({
    required this.id,
    required this.debtId,
    required this.amount,
    required this.paidDate,
    this.isExtra = false,
  });

  InstallmentPaymentEntity copyWith({
    int? id,
    int? debtId,
    double? amount,
    DateTime? paidDate,
    bool? isExtra,
  }) {
    return InstallmentPaymentEntity(
      id: id ?? this.id,
      debtId: debtId ?? this.debtId,
      amount: amount ?? this.amount,
      paidDate: paidDate ?? this.paidDate,
      isExtra: isExtra ?? this.isExtra,
    );
  }
}
