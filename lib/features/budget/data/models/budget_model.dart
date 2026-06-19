import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'category_budget_model.dart';

class BudgetModel {
  final int id;
  final double monthlyLimit;
  final int year;
  final int month;
  final bool rolloverEnabled;
  final double rolloverAmount;
  final List<CategoryBudgetModel> categoryBudgets;
  final double totalSpent;

  const BudgetModel({
    required this.id,
    required this.monthlyLimit,
    required this.year,
    required this.month,
    this.rolloverEnabled = false,
    this.rolloverAmount = 0.0,
    this.categoryBudgets = const [],
    this.totalSpent = 0.0,
  });

  factory BudgetModel.fromDrift(
    MonthlyBudgetTableData data, {
    List<CategoryBudgetModel> categoryBudgets = const [],
    double totalSpent = 0.0,
  }) {
    return BudgetModel(
      id: data.id,
      monthlyLimit: data.monthlyLimit,
      year: data.year,
      month: data.month,
      rolloverEnabled: data.rolloverEnabled,
      rolloverAmount: data.rolloverAmount,
      categoryBudgets: categoryBudgets,
      totalSpent: totalSpent,
    );
  }

  BudgetEntity toEntity() {
    return BudgetEntity(
      id: id,
      monthlyLimit: monthlyLimit,
      year: year,
      month: month,
      rolloverEnabled: rolloverEnabled,
      rolloverAmount: rolloverAmount,
      categoryBudgets: categoryBudgets.map((c) => c.toEntity()).toList(),
      totalSpent: totalSpent,
    );
  }

  factory BudgetModel.fromEntity(BudgetEntity entity) {
    return BudgetModel(
      id: entity.id,
      monthlyLimit: entity.monthlyLimit,
      year: entity.year,
      month: entity.month,
      rolloverEnabled: entity.rolloverEnabled,
      rolloverAmount: entity.rolloverAmount,
      categoryBudgets: entity.categoryBudgets
          .map((c) => CategoryBudgetModel.fromEntity(c))
          .toList(),
      totalSpent: entity.totalSpent,
    );
  }
}
