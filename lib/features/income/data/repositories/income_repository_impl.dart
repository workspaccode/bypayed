import 'package:bypayed/features/income/data/datasources/local/income_local_datasource.dart';
import 'package:bypayed/features/income/data/models/income_model.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:bypayed/features/income/domain/entities/income_summary.dart';
import 'package:bypayed/features/income/domain/repositories/income_repository.dart';

class IncomeRepositoryImpl implements IncomeRepository {
  final IncomeLocalDataSource _dataSource;

  IncomeRepositoryImpl(this._dataSource);

  @override
  Future<List<IncomeSourceEntity>> getIncomeSources() async {
    final data = await _dataSource.getIncomeSources();
    return data.map((d) => IncomeModel.fromDrift(d).toEntity()).toList();
  }

  @override
  Future<void> addIncomeSource(IncomeSourceEntity source) async {
    await _dataSource.addIncomeSource(source);
  }

  @override
  Future<void> updateIncomeSource(IncomeSourceEntity source) async {
    await _dataSource.updateIncomeSource(source);
  }

  @override
  Future<void> deleteIncomeSource(int id) async {
    await _dataSource.deleteIncomeSource(id);
  }

  @override
  Future<IncomeSummary> getIncomeSummary() async {
    final sources = await getIncomeSources();

    final recurring = sources
        .where((s) => s.isRecurring)
        .fold(0.0, (sum, s) => sum + s.amount);

    final oneTime = sources
        .where((s) => !s.isRecurring)
        .fold(0.0, (sum, s) => sum + s.amount);

    return IncomeSummary(
      totalRecurringIncome: recurring,
      totalOneTimeIncome: oneTime,
    );
  }

  @override
  Future<double> getTotalMonthlyIncome() {
    return _dataSource.getTotalMonthlyIncome();
  }
}
