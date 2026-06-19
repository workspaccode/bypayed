import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/debts/domain/entities/installment_payment_entity.dart';

abstract class DebtLocalDatasource {
  Future<List<DebtsTableData>> getActiveDebts();
  Future<List<DebtsTableData>> getAllDebts();
  Future<int> addDebt(DebtEntity debt);
  Future<void> updateDebt(DebtEntity debt);
  Future<void> deleteDebt(int id);
  
  Future<List<InstallmentPaymentsTableData>> getPaymentsForDebt(int debtId);
  Future<int> addInstallmentPayment(InstallmentPaymentEntity payment);
}
