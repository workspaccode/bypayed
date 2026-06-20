import 'dart:async';
import 'package:bypayed/features/debts/domain/repositories/debt_repository.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/goals/domain/entities/priority_score.dart';
import 'package:bypayed/features/goals/domain/repositories/goal_repository.dart';
import 'package:bypayed/features/income/domain/repositories/income_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'goals_state.dart';

class GoalsCubit extends Cubit<GoalsState> {
  final GoalRepository _goalRepository;
  final IncomeRepository _incomeRepository;
  final DebtRepository _debtRepository;

  StreamSubscription? _goalsSubscription;

  GoalsCubit(
    this._goalRepository,
    this._incomeRepository,
    this._debtRepository,
  ) : super(const GoalsState());

  Future<void> loadGoals() async {
    emit(state.copyWith(status: GoalsStatus.loading));

    await _goalsSubscription?.cancel();
    _goalsSubscription = _goalRepository.watchAllGoals().listen(
      (goals) async {
        try {
          final totalIncome = await _incomeRepository.getTotalMonthlyIncome();
          
          final activeDebts = await _debtRepository.getActiveDebts();
          final totalDebts = activeDebts.fold<double>(0.0, (sum, d) => sum + d.monthlyPayment);
          
          final totalAllocated = goals.fold<double>(0.0, (sum, g) => sum + g.monthlyAllocation);
          final available = (totalIncome - totalDebts).clamp(0.0, double.infinity);

          final scores = goals.map((g) {
            final score = PriorityScore.calculate(
              priority: g.priority,
              progressPct: g.progressPercentage,
              deadline: g.deadline,
              remainingAmount: g.remainingAmount,
            );
            
            // Calculate a suggested boost
            final remainingBudget = available - totalAllocated;
            final suggested = remainingBudget > 0 ? remainingBudget / goals.length : 0.0;

            return PriorityScore(
              goalId: g.id,
              goalName: g.name,
              score: score,
              estimatedMonths: g.estimatedMonthsToComplete(g.monthlyAllocation),
              suggestedBoost: suggested,
            );
          }).toList()
            ..sort((a, b) => b.score.compareTo(a.score));

          emit(state.copyWith(
            goals: goals,
            priorityScores: scores,
            totalAllocated: totalAllocated,
            availableForGoals: available,
            isOverAllocated: totalAllocated > available,
            status: GoalsStatus.loaded,
          ));
        } catch (e) {
          emit(state.copyWith(
            status: GoalsStatus.error,
            errorMessage: 'فشل تحميل بيانات الأهداف: ${e.toString()}',
          ));
        }
      },
      onError: (e) {
        emit(state.copyWith(
          status: GoalsStatus.error,
          errorMessage: 'فشل تتبع الأهداف: ${e.toString()}',
        ));
      },
    );
  }

  Future<void> addGoal(GoalEntity goal) async {
    try {
      await _goalRepository.addGoal(goal);
    } catch (e) {
      emit(state.copyWith(
        status: GoalsStatus.error,
        errorMessage: 'فشل إضافة الهدف: ${e.toString()}',
      ));
    }
  }

  Future<void> updateGoal(GoalEntity goal) async {
    try {
      await _goalRepository.updateGoal(goal);
    } catch (e) {
      emit(state.copyWith(
        status: GoalsStatus.error,
        errorMessage: 'فشل تحديث الهدف: ${e.toString()}',
      ));
    }
  }

  Future<void> deleteGoal(int id) async {
    try {
      await _goalRepository.deleteGoal(id);
    } catch (e) {
      emit(state.copyWith(
        status: GoalsStatus.error,
        errorMessage: 'فشل حذف الهدف: ${e.toString()}',
      ));
    }
  }

  Future<void> contributeToGoal(int goalId, double amount, String source) async {
    try {
      await _goalRepository.contributeToGoal(goalId, amount, source);
    } catch (e) {
      emit(state.copyWith(
        status: GoalsStatus.error,
        errorMessage: 'فشل إضافة مساهمة: ${e.toString()}',
      ));
    }
  }

  Future<void> reorderPriorities(List<int> orderedGoalIds) async {
    try {
      await _goalRepository.reorderPriorities(orderedGoalIds);
    } catch (e) {
      emit(state.copyWith(
        status: GoalsStatus.error,
        errorMessage: 'فشل إعادة ترتيب الأولويات: ${e.toString()}',
      ));
    }
  }

  Future<void> accelerateGoal(int goalId, double boostAmount) async {
    try {
      final goals = state.goals;
      final targetGoal = goals.firstWhere((g) => g.id == goalId);

      // lower priority goals: priority number is larger than targetGoal.priority
      final lowerPriorityGoals = goals
          .where((g) => g.id != goalId && g.priority > targetGoal.priority)
          .toList()
        ..sort((a, b) => b.priority.compareTo(a.priority));

      double remaining = boostAmount;
      for (final goal in lowerPriorityGoals) {
        if (remaining <= 0) break;
        final maxReduction = goal.monthlyAllocation * 0.20; // max 20% reduction
        final reduction = maxReduction > remaining ? remaining : maxReduction;
        if (reduction > 0) {
          await _goalRepository.updateGoal(
            goal.copyWith(
              monthlyAllocation: (goal.monthlyAllocation - reduction).clamp(0.0, double.infinity),
            ),
          );
          remaining -= reduction;
        }
      }

      final actualBoost = boostAmount - remaining;
      await _goalRepository.updateGoal(
        targetGoal.copyWith(
          monthlyAllocation: targetGoal.monthlyAllocation + actualBoost,
        ),
      );
    } catch (e) {
      emit(state.copyWith(
        status: GoalsStatus.error,
        errorMessage: 'فشل تسريع الهدف: ${e.toString()}',
      ));
    }
  }

  @override
  Future<void> close() {
    _goalsSubscription?.cancel();
    return super.close();
  }
}
