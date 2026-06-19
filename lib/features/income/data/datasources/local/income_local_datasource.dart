import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';

abstract class IncomeLocalDataSource {
  Future<List<IncomeSourcesTableData>> getIncomeSources();
  Future<int> addIncomeSource(IncomeSourceEntity source);
  Future<void> updateIncomeSource(IncomeSourceEntity source);
  Future<void> deleteIncomeSource(int id);
  Future<double> getTotalMonthlyIncome();
}
