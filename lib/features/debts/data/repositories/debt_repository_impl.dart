import 'package:bypayed/features/debts/data/datasources/local/debt_local_datasource.dart';
import 'package:bypayed/features/debts/data/models/debt_model.dart';
import 'package:bypayed/features/debts/data/models/installment_payment_model.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/debts/domain/entities/installment_payment_entity.dart';
import 'package:bypayed/features/debts/domain/repositories/debt_repository.dart';

class DebtRepositoryImpl implements DebtRepository {
  final DebtLocalDatasource _dataSource;

  DebtRepositoryImpl(this._dataSource);

  @override
  Future<List<DebtEntity>> getActiveDebts() async {
    final data = await _dataSource.getActiveDebts();
    return data.map((d) => DebtModel.fromDrift(d).toEntity()).toList();
  }

  @override
  Future<List<DebtEntity>> getAllDebts() async {
    final data = await _dataSource.getAllDebts();
    return data.map((d) => DebtModel.fromDrift(d).toEntity()).toList();
  }

  @override
  Future<void> addDebt(DebtEntity debt) async {
    await _dataSource.addDebt(debt);
  }

  @override
  Future<void> updateDebt(DebtEntity debt) async {
    await _dataSource.updateDebt(debt);
  }

  @override
  Future<void> deleteDebt(int id) async {
    await _dataSource.deleteDebt(id);
  }

  @override
  Future<List<InstallmentPaymentEntity>> getPaymentsForDebt(int debtId) async {
    final data = await _dataSource.getPaymentsForDebt(debtId);
    return data
        .map((p) => InstallmentPaymentModel.fromDrift(p).toEntity())
        .toList();
  }

  @override
  Future<void> addInstallmentPayment(InstallmentPaymentEntity payment) async {
    await _dataSource.addInstallmentPayment(payment);
  }
}
