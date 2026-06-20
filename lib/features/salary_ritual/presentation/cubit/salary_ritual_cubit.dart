import 'dart:convert';
import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/debts/domain/repositories/debt_repository.dart';
import 'package:bypayed/features/goals/domain/repositories/goal_repository.dart';
import 'package:bypayed/features/income/domain/repositories/income_repository.dart';
import 'package:bypayed/features/salary_ritual/domain/services/salary_distribution_service.dart';
import 'package:bypayed/features/supplies/domain/repositories/supply_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'salary_ritual_state.dart';

class SalaryRitualCubit extends Cubit<SalaryRitualState> {
  final SalaryDistributionService _distributionService;
  final IncomeRepository _incomeRepository;
  final DebtRepository _debtRepository;
  final GoalRepository _goalRepository;
  final SupplyRepository _supplyRepository;
  final AppDatabase _db;

  SalaryRitualCubit(
    this._distributionService,
    this._incomeRepository,
    this._debtRepository,
    this._goalRepository,
    this._supplyRepository,
    this._db,
  ) : super(const SalaryRitualState());

  Future<void> calculateDistribution({double extraSavingsBoost = 0.0}) async {
    emit(state.copyWith(status: SalaryRitualStatus.loading, extraSavingsBoost: extraSavingsBoost));
    try {
      final totalIncome = await _incomeRepository.getTotalMonthlyIncome();
      final debts = await _debtRepository.getActiveDebts();
      final goals = await _goalRepository.getActiveGoals();
      final supplies = await _supplyRepository.getActiveSupplies();
      
      final autoDeductSupplies = supplies.where((s) => s.isAutoDeduct).toList();

      final result = await _distributionService.calculate(
        totalIncome: totalIncome,
        debts: debts,
        goals: goals,
        autoDeductSupplies: autoDeductSupplies,
        extraSavingsBoost: extraSavingsBoost,
      );

      emit(state.copyWith(
        distribution: result,
        status: SalaryRitualStatus.calculated,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: SalaryRitualStatus.error,
        errorMessage: 'فشل حساب التوزيع: ${e.toString()}',
      ));
    }
  }

  Future<void> confirmDistribution() async {
    final dist = state.distribution;
    if (dist == null) return;

    emit(state.copyWith(status: SalaryRitualStatus.loading));
    try {
      // 1. Contribute to goals that are marked as auto-deduct
      for (final goal in dist.goalDetails) {
        if (goal.isAutoDeduct && goal.monthlyAllocation > 0) {
          await _goalRepository.contributeToGoal(
            goal.id,
            goal.monthlyAllocation,
            'salary_auto',
          );
        }
      }

      // 2. Mark auto-deduct supplies as paid
      for (final supply in dist.supplyDetails) {
        if (supply.isAutoDeduct) {
          await _supplyRepository.markAsPaid(supply.id);
        }
      }

      // 3. Save distribution history log to database
      final companion = SalaryDistributionsTableCompanion.insert(
        distributionDate: DateTime.now(),
        totalSalary: dist.totalIncome,
        totalDebts: dist.totalDebts,
        totalGoals: dist.totalGoals,
        totalSupplies: dist.totalSupplies,
        freeBalance: dist.freeBalance,
        detailsJson: jsonEncode({
          'extraSavingsBoost': dist.extraSavings,
          'dailyBudget': dist.dailyBudget,
          'debtsCount': dist.debtDetails.length,
          'goalsCount': dist.goalDetails.length,
          'suppliesCount': dist.supplyDetails.length,
        }),
      );

      await _db.addSalaryDistribution(companion);

      emit(state.copyWith(status: SalaryRitualStatus.success));
    } catch (e) {
      emit(state.copyWith(
        status: SalaryRitualStatus.error,
        errorMessage: 'فشل تأكيد وتطبيق التوزيع: ${e.toString()}',
      ));
    }
  }
}
