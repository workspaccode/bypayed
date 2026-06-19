import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';

class DebtModel {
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

  const DebtModel({
    required this.id,
    required this.name,
    required this.totalAmount,
    required this.remainingAmount,
    required this.monthlyPayment,
    required this.totalInstallments,
    required this.paidInstallments,
    required this.interestRate,
    required this.dueDayOfMonth,
    required this.status,
    required this.startDate,
    this.endDate,
    this.snoozedNotification = false,
  });

  factory DebtModel.fromDrift(DebtsTableData data) {
    return DebtModel(
      id: data.id,
      name: data.name,
      totalAmount: data.totalAmount,
      remainingAmount: data.remainingAmount,
      monthlyPayment: data.monthlyPayment,
      totalInstallments: data.totalInstallments,
      paidInstallments: data.paidInstallments,
      interestRate: data.interestRate,
      dueDayOfMonth: data.dueDayOfMonth,
      status: _statusFromString(data.status),
      startDate: data.startDate,
      endDate: data.endDate,
      snoozedNotification: data.snoozedNotification,
    );
  }

  DebtEntity toEntity() {
    return DebtEntity(
      id: id,
      name: name,
      totalAmount: totalAmount,
      remainingAmount: remainingAmount,
      monthlyPayment: monthlyPayment,
      totalInstallments: totalInstallments,
      paidInstallments: paidInstallments,
      interestRate: interestRate,
      dueDayOfMonth: dueDayOfMonth,
      status: status,
      startDate: startDate,
      endDate: endDate,
      snoozedNotification: snoozedNotification,
    );
  }

  factory DebtModel.fromEntity(DebtEntity entity) {
    return DebtModel(
      id: entity.id,
      name: entity.name,
      totalAmount: entity.totalAmount,
      remainingAmount: entity.remainingAmount,
      monthlyPayment: entity.monthlyPayment,
      totalInstallments: entity.totalInstallments,
      paidInstallments: entity.paidInstallments,
      interestRate: entity.interestRate,
      dueDayOfMonth: entity.dueDayOfMonth,
      status: entity.status,
      startDate: entity.startDate,
      endDate: entity.endDate,
      snoozedNotification: entity.snoozedNotification,
    );
  }

  static DebtStatus _statusFromString(String value) {
    switch (value) {
      case 'completed':
        return DebtStatus.completed;
      case 'paused':
        return DebtStatus.paused;
      default:
        return DebtStatus.active;
    }
  }
}
