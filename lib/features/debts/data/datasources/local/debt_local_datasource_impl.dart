import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/debts/domain/entities/installment_payment_entity.dart';
import 'package:drift/drift.dart';

import 'debt_local_datasource.dart';

class DebtLocalDatasourceImpl implements DebtLocalDatasource {
  final AppDatabase _db;

  DebtLocalDatasourceImpl(this._db);

  @override
  Future<List<DebtsTableData>> getActiveDebts() {
    return _db.getActiveDebts();
  }

  @override
  Future<List<DebtsTableData>> getAllDebts() {
    return _db.getAllDebts();
  }

  @override
  Future<int> addDebt(DebtEntity debt) {
    return _db.addDebt(
      DebtsTableCompanion.insert(
        name: debt.name,
        totalAmount: debt.totalAmount,
        remainingAmount: debt.remainingAmount,
        monthlyPayment: debt.monthlyPayment,
        totalInstallments: debt.totalInstallments,
        paidInstallments: Value(debt.paidInstallments),
        interestRate: Value(debt.interestRate),
        dueDayOfMonth: debt.dueDayOfMonth,
        status: Value(debt.status.name),
        startDate: debt.startDate,
        endDate: Value(debt.endDate),
        snoozedNotification: Value(debt.snoozedNotification),
      ),
    );
  }

  @override
  Future<void> updateDebt(DebtEntity debt) {
    return _db.updateDebt(
      DebtsTableCompanion(
        id: Value(debt.id),
        name: Value(debt.name),
        totalAmount: Value(debt.totalAmount),
        remainingAmount: Value(debt.remainingAmount),
        monthlyPayment: Value(debt.monthlyPayment),
        totalInstallments: Value(debt.totalInstallments),
        paidInstallments: Value(debt.paidInstallments),
        interestRate: Value(debt.interestRate),
        dueDayOfMonth: Value(debt.dueDayOfMonth),
        status: Value(debt.status.name),
        startDate: Value(debt.startDate),
        endDate: Value(debt.endDate),
        snoozedNotification: Value(debt.snoozedNotification),
      ),
    );
  }

  @override
  Future<void> deleteDebt(int id) {
    return _db.deleteDebt(id);
  }

  @override
  Future<List<InstallmentPaymentsTableData>> getPaymentsForDebt(int debtId) {
    return _db.getPaymentsForDebt(debtId);
  }

  @override
  Future<int> addInstallmentPayment(InstallmentPaymentEntity payment) {
    return _db.addInstallmentPayment(
      InstallmentPaymentsTableCompanion.insert(
        debtId: payment.debtId,
        amount: payment.amount,
        paidDate: payment.paidDate,
        isExtra: Value(payment.isExtra),
      ),
    );
  }
}
