import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:bypayed/features/income/domain/entities/income_summary.dart';

abstract class IncomeRepository {
  Future<List<IncomeSourceEntity>> getIncomeSources();
  Future<void> addIncomeSource(IncomeSourceEntity source);
  Future<void> updateIncomeSource(IncomeSourceEntity source);
  Future<void> deleteIncomeSource(int id);
  Future<IncomeSummary> getIncomeSummary();
  Future<double> getTotalMonthlyIncome();
}
