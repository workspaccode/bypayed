import 'package:bypayed/core/database/app_database.dart';

abstract class BudgetLocalDatasource {
  Future<MonthlyBudgetTableData?> getBudgetForMonth(int year, int month);
  Future<int> addMonthlyBudget(MonthlyBudgetTableCompanion budget);
  Future<void> updateMonthlyBudget(MonthlyBudgetTableCompanion budget);
  Future<List<CategoryBudgetTableData>> getCategoryBudgets(int budgetId);
  Future<int> addCategoryBudget(CategoryBudgetTableCompanion entry);
  Future<void> deleteCategoryBudgets(int budgetId);
  
  // Methods to query transactions for spent calculations
  Future<List<TransactionsTableData>> getTransactions();
}
