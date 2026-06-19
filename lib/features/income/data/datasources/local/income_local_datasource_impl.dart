import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:drift/drift.dart';

import 'income_local_datasource.dart';

class IncomeLocalDataSourceImpl implements IncomeLocalDataSource {
  final AppDatabase _db;

  IncomeLocalDataSourceImpl(this._db);

  @override
  Future<List<IncomeSourcesTableData>> getIncomeSources() {
    return _db.getIncomeSources();
  }

  @override
  Future<int> addIncomeSource(IncomeSourceEntity source) {
    return _db.addIncomeSource(
      IncomeSourcesTableCompanion.insert(
        name: source.name,
        amount: source.amount,
        type: source.type.name,
        tag: Value(source.tag),
        dayOfMonth: Value(source.dayOfMonth),
        isRecurring: Value(source.isRecurring),
        createdAt: source.createdAt,
      ),
    );
  }

  @override
  Future<void> updateIncomeSource(IncomeSourceEntity source) {
    return _db.updateIncomeSource(
      IncomeSourcesTableCompanion(
        id: Value(source.id),
        name: Value(source.name),
        amount: Value(source.amount),
        type: Value(source.type.name),
        tag: Value(source.tag),
        dayOfMonth: Value(source.dayOfMonth),
        isRecurring: Value(source.isRecurring),
      ),
    );
  }

  @override
  Future<void> deleteIncomeSource(int id) {
    return _db.deleteIncomeSource(id);
  }

  @override
  Future<double> getTotalMonthlyIncome() {
    return _db.getTotalMonthlyIncome();
  }
}
