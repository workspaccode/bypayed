import 'package:bypayed/features/expenses/domain/entities/transaction_entity.dart';

/// Levels of budget warnings.
enum BudgetAlertLevel {
  green,
  yellow,
  orange,
  red;

  static BudgetAlertLevel fromPercentage(double percentage) {
    if (percentage < 0.70) return BudgetAlertLevel.green;
    if (percentage < 0.90) return BudgetAlertLevel.yellow;
    if (percentage < 1.00) return BudgetAlertLevel.orange;
    return BudgetAlertLevel.red;
  }

  String get arabicLabel {
    switch (this) {
      case BudgetAlertLevel.green:
        return 'آمن';
      case BudgetAlertLevel.yellow:
        return 'انتبه';
      case BudgetAlertLevel.orange:
        return 'تحذير';
      case BudgetAlertLevel.red:
        return 'تجاوز الحد';
    }
  }
}

/// Domain entity for a specific category's budget limit.
class CategoryBudgetEntity {
  final int id;
  final int budgetId;
  final TransactionCategory category;
  final double limitAmount;
  final double spentAmount;

  const CategoryBudgetEntity({
    required this.id,
    required this.budgetId,
    required this.category,
    required this.limitAmount,
    this.spentAmount = 0.0,
  });

  double get percentage {
    if (limitAmount <= 0) return 0.0;
    return spentAmount / limitAmount;
  }

  BudgetAlertLevel get alertLevel => BudgetAlertLevel.fromPercentage(percentage);

  CategoryBudgetEntity copyWith({
    int? id,
    int? budgetId,
    TransactionCategory? category,
    double? limitAmount,
    double? spentAmount,
  }) {
    return CategoryBudgetEntity(
      id: id ?? this.id,
      budgetId: budgetId ?? this.budgetId,
      category: category ?? this.category,
      limitAmount: limitAmount ?? this.limitAmount,
      spentAmount: spentAmount ?? this.spentAmount,
    );
  }
}

/// Domain entity for a monthly overall budget.
class BudgetEntity {
  final int id;
  final double monthlyLimit;
  final int year;
  final int month;
  final bool rolloverEnabled;
  final double rolloverAmount;
  final List<CategoryBudgetEntity> categoryBudgets;
  final double totalSpent;

  const BudgetEntity({
    required this.id,
    required this.monthlyLimit,
    required this.year,
    required this.month,
    this.rolloverEnabled = false,
    this.rolloverAmount = 0.0,
    this.categoryBudgets = const [],
    this.totalSpent = 0.0,
  });

  double get effectiveLimit => monthlyLimit + (rolloverEnabled ? rolloverAmount : 0.0);

  double get percentage {
    final limit = effectiveLimit;
    if (limit <= 0) return 0.0;
    return totalSpent / limit;
  }

  BudgetAlertLevel get alertLevel => BudgetAlertLevel.fromPercentage(percentage);

  double get remainingAmount => (effectiveLimit - totalSpent).clamp(0.0, double.infinity);

  BudgetEntity copyWith({
    int? id,
    double? monthlyLimit,
    int? year,
    int? month,
    bool? rolloverEnabled,
    double? rolloverAmount,
    List<CategoryBudgetEntity>? categoryBudgets,
    double? totalSpent,
  }) {
    return BudgetEntity(
      id: id ?? this.id,
      monthlyLimit: monthlyLimit ?? this.monthlyLimit,
      year: year ?? this.year,
      month: month ?? this.month,
      rolloverEnabled: rolloverEnabled ?? this.rolloverEnabled,
      rolloverAmount: rolloverAmount ?? this.rolloverAmount,
      categoryBudgets: categoryBudgets ?? this.categoryBudgets,
      totalSpent: totalSpent ?? this.totalSpent,
    );
  }
}

/// Domain entity for a budget suggestion/insight.
class SmartSuggestion {
  final String message;
  final String type; // info, warning, success

  const SmartSuggestion({
    required this.message,
    required this.type,
  });
}
