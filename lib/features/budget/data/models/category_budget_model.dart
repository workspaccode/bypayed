import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'package:bypayed/features/expenses/domain/entities/transaction_entity.dart';

class CategoryBudgetModel {
  final int id;
  final int budgetId;
  final TransactionCategory category;
  final double limitAmount;
  final double spentAmount;

  const CategoryBudgetModel({
    required this.id,
    required this.budgetId,
    required this.category,
    required this.limitAmount,
    this.spentAmount = 0.0,
  });

  factory CategoryBudgetModel.fromDrift(CategoryBudgetTableData data, {double spentAmount = 0.0}) {
    return CategoryBudgetModel(
      id: data.id,
      budgetId: data.budgetId,
      category: _categoryFromString(data.category),
      limitAmount: data.limitAmount,
      spentAmount: spentAmount,
    );
  }

  CategoryBudgetEntity toEntity() {
    return CategoryBudgetEntity(
      id: id,
      budgetId: budgetId,
      category: category,
      limitAmount: limitAmount,
      spentAmount: spentAmount,
    );
  }

  factory CategoryBudgetModel.fromEntity(CategoryBudgetEntity entity) {
    return CategoryBudgetModel(
      id: entity.id,
      budgetId: entity.budgetId,
      category: entity.category,
      limitAmount: entity.limitAmount,
      spentAmount: entity.spentAmount,
    );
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
