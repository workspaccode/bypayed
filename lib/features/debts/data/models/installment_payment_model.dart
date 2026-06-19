import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/debts/domain/entities/installment_payment_entity.dart';

class InstallmentPaymentModel {
  final int id;
  final int debtId;
  final double amount;
  final DateTime paidDate;
  final bool isExtra;

  const InstallmentPaymentModel({
    required this.id,
    required this.debtId,
    required this.amount,
    required this.paidDate,
    required this.isExtra,
  });

  factory InstallmentPaymentModel.fromDrift(InstallmentPaymentsTableData data) {
    return InstallmentPaymentModel(
      id: data.id,
      debtId: data.debtId,
      amount: data.amount,
      paidDate: data.paidDate,
      isExtra: data.isExtra,
    );
  }

  InstallmentPaymentEntity toEntity() {
    return InstallmentPaymentEntity(
      id: id,
      debtId: debtId,
      amount: amount,
      paidDate: paidDate,
      isExtra: isExtra,
    );
  }

  factory InstallmentPaymentModel.fromEntity(InstallmentPaymentEntity entity) {
    return InstallmentPaymentModel(
      id: entity.id,
      debtId: entity.debtId,
      amount: entity.amount,
      paidDate: entity.paidDate,
      isExtra: entity.isExtra,
    );
  }
}
