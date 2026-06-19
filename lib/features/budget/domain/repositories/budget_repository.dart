import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'package:bypayed/features/expenses/domain/entities/transaction_entity.dart';

abstract class BudgetRepository {
  Future<BudgetEntity?> getBudgetForMonth(int year, int month);
  Future<void> saveBudget(BudgetEntity budget);
  Future<void> updateCategoryLimit(int budgetId, TransactionCategory category, double limitAmount);
  Future<void> deleteCategoryLimit(int budgetId, TransactionCategory category);
  Future<double> getCategorySpent(int year, int month, TransactionCategory category);
  Future<double> getTotalSpent(int year, int month);
}
