import 'package:bypayed/core/database/app_database.dart';
import 'budget_local_datasource.dart';

class BudgetLocalDatasourceImpl implements BudgetLocalDatasource {
  final AppDatabase _db;

  BudgetLocalDatasourceImpl(this._db);

  @override
  Future<MonthlyBudgetTableData?> getBudgetForMonth(int year, int month) {
    return _db.getBudgetForMonth(year, month);
  }

  @override
  Future<int> addMonthlyBudget(MonthlyBudgetTableCompanion budget) {
    return _db.addMonthlyBudget(budget);
  }

  @override
  Future<void> updateMonthlyBudget(MonthlyBudgetTableCompanion budget) {
    return _db.updateMonthlyBudget(budget);
  }

  @override
  Future<List<CategoryBudgetTableData>> getCategoryBudgets(int budgetId) {
    return _db.getCategoryBudgets(budgetId);
  }

  @override
  Future<int> addCategoryBudget(CategoryBudgetTableCompanion entry) {
    return _db.addCategoryBudget(entry);
  }

  @override
  Future<void> deleteCategoryBudgets(int budgetId) {
    return _db.deleteCategoryBudgets(budgetId);
  }

  @override
  Future<List<TransactionsTableData>> getTransactions() {
    return _db.getTransactions();
  }
}
