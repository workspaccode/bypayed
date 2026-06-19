import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/debts/domain/entities/installment_payment_entity.dart';

abstract class DebtRepository {
  Future<List<DebtEntity>> getActiveDebts();
  Future<List<DebtEntity>> getAllDebts();
  Future<void> addDebt(DebtEntity debt);
  Future<void> updateDebt(DebtEntity debt);
  Future<void> deleteDebt(int id);
  
  Future<List<InstallmentPaymentEntity>> getPaymentsForDebt(int debtId);
  Future<void> addInstallmentPayment(InstallmentPaymentEntity payment);
}
