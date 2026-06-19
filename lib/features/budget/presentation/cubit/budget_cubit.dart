import 'package:bypayed/core/services/notification_service.dart';
import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';
import 'package:bypayed/features/budget/domain/repositories/budget_repository.dart';
import 'package:bypayed/features/expenses/domain/entities/transaction_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'budget_state.dart';

class BudgetCubit extends Cubit<BudgetState> {
  final BudgetRepository _repository;
  final NotificationService _notificationService;

  BudgetCubit(this._repository, this._notificationService) : super(BudgetInitial());

  Future<void> loadBudget({int? year, int? month}) async {
    final now = DateTime.now();
    final y = year ?? now.year;
    final m = month ?? now.month;

    emit(BudgetLoading());
    try {
      final budget = await _repository.getBudgetForMonth(y, m);
      if (budget == null) {
        emit(BudgetEmpty(year: y, month: m));
      } else {
        final suggestions = _generateSuggestions(budget);
        
        // Trigger push alerts based on budget percentage
        if (budget.percentage >= 0.70) {
          await _notificationService.showBudgetAlert(
            budgetId: budget.id,
            percentage: budget.percentage * 100,
          );
        }

        // Trigger category alerts
        for (final cat in budget.categoryBudgets) {
          if (cat.percentage >= 0.70) {
            await _notificationService.showBudgetAlert(
              budgetId: cat.id + 10000, // unique namespace
              percentage: cat.percentage * 100,
              categoryName: cat.category.name,
            );
          }
        }

        emit(BudgetLoaded(budget: budget, suggestions: suggestions));
      }
    } catch (e) {
      emit(BudgetError('فشل تحميل الميزانية: ${e.toString()}'));
    }
  }

  Future<void> setBudget({
    required double monthlyLimit,
    required int year,
    required int month,
    required bool rolloverEnabled,
    required double rolloverAmount,
    required List<CategoryBudgetEntity> categoryBudgets,
  }) async {
    try {
      final budget = BudgetEntity(
        id: 0,
        monthlyLimit: monthlyLimit,
        year: year,
        month: month,
        rolloverEnabled: rolloverEnabled,
        rolloverAmount: rolloverAmount,
        categoryBudgets: categoryBudgets,
      );

      await _repository.saveBudget(budget);
      await loadBudget(year: year, month: month);
    } catch (e) {
      emit(BudgetError('فشل حفظ الميزانية: ${e.toString()}'));
    }
  }

  Future<void> updateCategoryLimit({
    required int budgetId,
    required TransactionCategory category,
    required double limitAmount,
    required int year,
    required int month,
  }) async {
    try {
      await _repository.updateCategoryLimit(budgetId, category, limitAmount);
      await loadBudget(year: year, month: month);
    } catch (e) {
      emit(BudgetError('فشل تحديث حد الفئة: ${e.toString()}'));
    }
  }

  Future<void> deleteCategoryLimit({
    required int budgetId,
    required TransactionCategory category,
    required int year,
    required int month,
  }) async {
    try {
      await _repository.deleteCategoryLimit(budgetId, category);
      await loadBudget(year: year, month: month);
    } catch (e) {
      emit(BudgetError('فشل حذف حد الفئة: ${e.toString()}'));
    }
  }

  List<SmartSuggestion> _generateSuggestions(BudgetEntity budget) {
    final now = DateTime.now();
    final suggestions = <SmartSuggestion>[];

    // Total spent alert level
    if (budget.percentage >= 1.0) {
      suggestions.add(const SmartSuggestion(
        message: '🔴 لقد تجاوزت الميزانية الإجمالية المحددة لهذا الشهر. حاول تقليل المصاريف الاختيارية فوراً.',
        type: 'warning',
      ));
    } else if (budget.percentage >= 0.90) {
      suggestions.add(const SmartSuggestion(
        message: '🟠 تحذير: استهلكت أكثر من ٩٠٪ من الميزانية الكلية. تبقت ميزانية محدودة جداً.',
        type: 'warning',
      ));
    } else if (budget.percentage >= 0.70) {
      suggestions.add(const SmartSuggestion(
        message: '🟡 انتبه: لقد أنفقت أكثر من ٧٠٪ من ميزانيتك. يُنصح بالتحكم في النفقات الترفيهية.',
        type: 'info',
      ));
    } else {
      suggestions.add(const SmartSuggestion(
        message: '🟢 وضعك المالي ممتاز هذا الشهر! إنفاقك ما يزال ضمن الحدود الآمنة.',
        type: 'success',
      ));
    }

    // Daily spending recommendation
    final totalDays = DateTime(budget.year, budget.month + 1, 0).day;
    final remainingDays = (budget.year == now.year && budget.month == now.month)
        ? (totalDays - now.day + 1)
        : totalDays;

    if (remainingDays > 0 && budget.remainingAmount > 0) {
      final dailyAllowance = budget.remainingAmount / remainingDays;
      suggestions.add(SmartSuggestion(
        message: '💸 ميزانيتك اليومية المقترحة هي ${dailyAllowance.toStringAsFixed(0)} ج.م للمحافظة على الهدف المالي حتى نهاية الشهر ($remainingDays يوم متبقي).',
        type: 'info',
      ));
    }

    // Category specific alerts
    for (final cat in budget.categoryBudgets) {
      if (cat.percentage >= 1.0) {
        suggestions.add(SmartSuggestion(
          message: '⚠️ ميزانية فئة (${_getCategoryArabicName(cat.category)}) تم تجاوزها بالكامل!',
          type: 'warning',
        ));
      } else if (cat.percentage >= 0.80) {
        suggestions.add(SmartSuggestion(
          message: '⚠️ ميزانية فئة (${_getCategoryArabicName(cat.category)}) بلغت ${(cat.percentage * 100).toStringAsFixed(0)}٪.',
          type: 'info',
        ));
      }
    }

    return suggestions;
  }

  String _getCategoryArabicName(TransactionCategory category) {
    switch (category) {
      case TransactionCategory.food:
        return 'الطعام';
      case TransactionCategory.transport:
        return 'المواصلات';
      case TransactionCategory.bills:
        return 'الفواتير';
      case TransactionCategory.entertainment:
        return 'الترفيه';
      case TransactionCategory.shopping:
        return 'التسوق';
      case TransactionCategory.salary:
        return 'الراتب';
      case TransactionCategory.other:
        return 'أخرى';
    }
  }
}
