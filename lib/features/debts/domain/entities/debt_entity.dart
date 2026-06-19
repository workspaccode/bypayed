/// Status of a debt/installment.
enum DebtStatus {
  active,
  completed,
  paused;

  String get arabicName {
    switch (this) {
      case DebtStatus.active:
        return 'نشط';
      case DebtStatus.completed:
        return 'مكتمل';
      case DebtStatus.paused:
        return 'موقوف مؤقتاً';
    }
  }
}

/// Domain entity for a debt or installment.
class DebtEntity {
  final int id;
  final String name;
  final double totalAmount;
  final double remainingAmount;
  final double monthlyPayment;
  final int totalInstallments;
  final int paidInstallments;
  final double interestRate;
  final int dueDayOfMonth;
  final DebtStatus status;
  final DateTime startDate;
  final DateTime? endDate;
  final bool snoozedNotification;

  const DebtEntity({
    required this.id,
    required this.name,
    required this.totalAmount,
    required this.remainingAmount,
    required this.monthlyPayment,
    required this.totalInstallments,
    required this.paidInstallments,
    this.interestRate = 0.0,
    required this.dueDayOfMonth,
    required this.status,
    required this.startDate,
    this.endDate,
    this.snoozedNotification = false,
  });

  double get progress {
    if (totalAmount <= 0) return 1.0;
    return (totalAmount - remainingAmount) / totalAmount;
  }

  int get remainingInstallments {
    return totalInstallments - paidInstallments;
  }

  DebtEntity copyWith({
    int? id,
    String? name,
    double? totalAmount,
    double? remainingAmount,
    double? monthlyPayment,
    int? totalInstallments,
    int? paidInstallments,
    double? interestRate,
    int? dueDayOfMonth,
    DebtStatus? status,
    DateTime? startDate,
    DateTime? endDate,
    bool? snoozedNotification,
  }) {
    return DebtEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      totalAmount: totalAmount ?? this.totalAmount,
      remainingAmount: remainingAmount ?? this.remainingAmount,
      monthlyPayment: monthlyPayment ?? this.monthlyPayment,
      totalInstallments: totalInstallments ?? this.totalInstallments,
      paidInstallments: paidInstallments ?? this.paidInstallments,
      interestRate: interestRate ?? this.interestRate,
      dueDayOfMonth: dueDayOfMonth ?? this.dueDayOfMonth,
      status: status ?? this.status,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      snoozedNotification: snoozedNotification ?? this.snoozedNotification,
    );
  }
}
