import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/budget/data/datasources/local/budget_local_datasource.dart';
import 'package:bypayed/features/budget/data/models/budget_model.dart';
import 'package:bypayed/features/budget/data/models/category_budget_model.dart';
import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'package:bypayed/features/budget/domain/repositories/budget_repository.dart';
import 'package:bypayed/features/expenses/domain/entities/transaction_entity.dart';
import 'package:drift/drift.dart';

class BudgetRepositoryImpl implements BudgetRepository {
  final BudgetLocalDatasource _dataSource;

  BudgetRepositoryImpl(this._dataSource);

  @override
  Future<BudgetEntity?> getBudgetForMonth(int year, int month) async {
    final budgetData = await _dataSource.getBudgetForMonth(year, month);
    if (budgetData == null) return null;

    final categoriesData = await _dataSource.getCategoryBudgets(budgetData.id);
    final transactions = await _dataSource.getTransactions();

    // Filter transactions for this month/year that are expenses
    final monthlyExpenses = transactions.where((t) {
      return t.date.year == year &&
          t.date.month == month &&
          (t.type == 'expense' || t.type == 'مصروف');
    }).toList();

    final totalSpent = monthlyExpenses.fold<double>(0.0, (sum, t) => sum + t.amount);

    final List<CategoryBudgetModel> categoryModels = [];
    for (final catData in categoriesData) {
      final catEnum = _categoryFromString(catData.category);
      final spent = monthlyExpenses
          .where((t) => _categoryFromString(t.category) == catEnum)
          .fold<double>(0.0, (sum, t) => sum + t.amount);

      categoryModels.add(CategoryBudgetModel.fromDrift(catData, spentAmount: spent));
    }

    return BudgetModel.fromDrift(
      budgetData,
      categoryBudgets: categoryModels,
      totalSpent: totalSpent,
    ).toEntity();
  }

  @override
  Future<void> saveBudget(BudgetEntity budget) async {
    final existing = await _dataSource.getBudgetForMonth(budget.year, budget.month);
    
    int budgetId;
    if (existing != null) {
      budgetId = existing.id;
      // Update monthly limit details
      await _dataSource.updateMonthlyBudget(
        MonthlyBudgetTableCompanion(
          id: Value(existing.id),
          monthlyLimit: Value(budget.monthlyLimit),
          year: Value(budget.year),
          month: Value(budget.month),
          rolloverEnabled: Value(budget.rolloverEnabled),
          rolloverAmount: Value(budget.rolloverAmount),
        ),
      );
    } else {
      budgetId = await _dataSource.addMonthlyBudget(
        MonthlyBudgetTableCompanion.insert(
          monthlyLimit: budget.monthlyLimit,
          year: budget.year,
          month: budget.month,
          rolloverEnabled: Value(budget.rolloverEnabled),
          rolloverAmount: Value(budget.rolloverAmount),
        ),
      );
    }

    // Delete existing category limits and rewrite them
    await _dataSource.deleteCategoryBudgets(budgetId);
    for (final catBudget in budget.categoryBudgets) {
      await _dataSource.addCategoryBudget(
        CategoryBudgetTableCompanion.insert(
          budgetId: budgetId,
          category: catBudget.category.name,
          limitAmount: catBudget.limitAmount,
        ),
      );
    }
  }

  @override
  Future<void> updateCategoryLimit(int budgetId, TransactionCategory category, double limitAmount) async {
    // Check if category budget already exists
    final categoryBudgets = await _dataSource.getCategoryBudgets(budgetId);
    final exists = categoryBudgets.any((c) => _categoryFromString(c.category) == category);

    if (exists) {
      // Update by deleting and inserting to avoid complex Drift update logic in this DAO
      await deleteCategoryLimit(budgetId, category);
    }
    
    await _dataSource.addCategoryBudget(
      CategoryBudgetTableCompanion.insert(
        budgetId: budgetId,
        category: category.name,
        limitAmount: limitAmount,
      ),
    );
  }

  @override
  Future<void> deleteCategoryLimit(int budgetId, TransactionCategory category) async {
    final categories = await _dataSource.getCategoryBudgets(budgetId);
    for (final cat in categories) {
      if (_categoryFromString(cat.category) == category) {
        // Drift doesn't expose a single row delete for categories easily in the custom db layer,
        // but we can clear and rewrite or delete single row if we write it.
        // Wait, let's see: AppDatabase has deleteCategoryBudgets(budgetId) which deletes ALL category budgets.
        // To delete a specific category, let's look at what deleteCategoryBudgets does.
        // It deletes all.
        // So we can fetch all categories, filter out the deleted one, and rewrite the rest!
        final remaining = categories
            .where((c) => _categoryFromString(c.category) != category)
            .toList();
        
        await _dataSource.deleteCategoryBudgets(budgetId);
        for (final rem in remaining) {
          await _dataSource.addCategoryBudget(
            CategoryBudgetTableCompanion.insert(
              budgetId: budgetId,
              category: rem.category,
              limitAmount: rem.limitAmount,
            ),
          );
        }
        break;
      }
    }
  }

  @override
  Future<double> getCategorySpent(int year, int month, TransactionCategory category) async {
    final transactions = await _dataSource.getTransactions();
    return transactions.where((t) {
      return t.date.year == year &&
          t.date.month == month &&
          (t.type == 'expense' || t.type == 'مصروف') &&
          _categoryFromString(t.category) == category;
    }).fold<double>(0.0, (sum, t) => sum + t.amount);
  }

  @override
  Future<double> getTotalSpent(int year, int month) async {
    final transactions = await _dataSource.getTransactions();
    return transactions.where((t) {
      return t.date.year == year &&
          t.date.month == month &&
          (t.type == 'expense' || t.type == 'مصروف');
    }).fold<double>(0.0, (sum, t) => sum + t.amount);
  }

  static TransactionCategory _categoryFromString(String value) {
    switch (value) {
      case 'food':
      case 'طعام':
        return TransactionCategory.food;
      case 'transport':
      case 'مواصلات':
        return TransactionCategory.transport;
      case 'bills':
      case 'فواتير':
        return TransactionCategory.bills;
      case 'entertainment':
      case 'ترفيه':
        return TransactionCategory.entertainment;
      case 'shopping':
      case 'تسوق':
        return TransactionCategory.shopping;
      case 'salary':
      case 'راتب':
        return TransactionCategory.salary;
      case 'other':
      case 'أخرى':
      default:
        return TransactionCategory.other;
    }
  }
}
