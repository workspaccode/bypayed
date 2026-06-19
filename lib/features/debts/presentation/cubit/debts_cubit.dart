import 'package:bypayed/core/services/notification_service.dart';
import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/debts/domain/entities/debt_insight.dart';
import 'package:bypayed/features/debts/domain/entities/installment_payment_entity.dart';
import 'package:bypayed/features/debts/domain/repositories/debt_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'debts_state.dart';

class DebtsCubit extends Cubit<DebtsState> {
  final DebtRepository _repository;
  final NotificationService _notificationService;

  DebtsCubit(this._repository, this._notificationService) : super(DebtsInitial());

  Future<void> loadDebts() async {
    emit(DebtsLoading());
    try {
      final activeDebts = await _repository.getActiveDebts();
      final allDebts = await _repository.getAllDebts();

      // Snowball: Sort by remaining amount (ascending)
      final snowballDebts = List<DebtEntity>.from(activeDebts)
        ..sort((a, b) => a.remainingAmount.compareTo(b.remainingAmount));

      // Avalanche: Sort by interest rate (descending)
      final avalancheDebts = List<DebtEntity>.from(activeDebts)
        ..sort((a, b) => b.interestRate.compareTo(a.interestRate));

      double totalDebtAmount = 0;
      double totalRemainingAmount = 0;
      double totalMonthlyPayment = 0;

      for (final debt in activeDebts) {
        totalDebtAmount += debt.totalAmount;
        totalRemainingAmount += debt.remainingAmount;
        totalMonthlyPayment += debt.monthlyPayment;
      }

      // Calculate early payoff insights for each active debt
      final Map<int, List<DebtInsight>> earlyPayoffInsights = {};
      for (final debt in activeDebts) {
        earlyPayoffInsights[debt.id] = _calculateInsights(debt);
      }

      emit(DebtsLoaded(
        activeDebts: activeDebts,
        allDebts: allDebts,
        snowballDebts: snowballDebts,
        avalancheDebts: avalancheDebts,
        totalDebtAmount: totalDebtAmount,
        totalRemainingAmount: totalRemainingAmount,
        totalMonthlyPayment: totalMonthlyPayment,
        earlyPayoffInsights: earlyPayoffInsights,
      ));
    } catch (e) {
      emit(DebtsError('فشل تحميل الديون والأقساط: ${e.toString()}'));
    }
  }

  Future<void> addDebt(DebtEntity debt) async {
    try {
      await _repository.addDebt(debt);
      
      // Schedule local notifications for the debt
      if (debt.status == DebtStatus.active) {
        await _notificationService.scheduleDebtReminders(
          debtId: debt.id,
          debtName: debt.name,
          dueDayOfMonth: debt.dueDayOfMonth,
          amount: debt.monthlyPayment,
        );
      }
      
      await loadDebts();
    } catch (e) {
      emit(DebtsError('فشل إضافة الدين: ${e.toString()}'));
    }
  }

  Future<void> updateDebt(DebtEntity debt) async {
    try {
      await _repository.updateDebt(debt);
      
      // Update local notifications
      if (debt.status == DebtStatus.active) {
        await _notificationService.cancelDebtReminders(debt.id);
        await _notificationService.scheduleDebtReminders(
          debtId: debt.id,
          debtName: debt.name,
          dueDayOfMonth: debt.dueDayOfMonth,
          amount: debt.monthlyPayment,
        );
      } else {
        await _notificationService.cancelDebtReminders(debt.id);
      }
      
      await loadDebts();
    } catch (e) {
      emit(DebtsError('فشل تحديث الدين: ${e.toString()}'));
    }
  }

  Future<void> deleteDebt(int id) async {
    try {
      await _notificationService.cancelDebtReminders(id);
      await _repository.deleteDebt(id);
      await loadDebts();
    } catch (e) {
      emit(DebtsError('فشل حذف الدين: ${e.toString()}'));
    }
  }

  Future<void> payInstallment({
    required int debtId,
    required double amount,
    required bool isExtra,
  }) async {
    try {
      final debts = await _repository.getAllDebts();
      final debt = debts.firstWhere((d) => d.id == debtId);

      // Create payment record
      final payment = InstallmentPaymentEntity(
        id: 0,
        debtId: debtId,
        amount: amount,
        paidDate: DateTime.now(),
        isExtra: isExtra,
      );
      await _repository.addInstallmentPayment(payment);

      // Update debt remaining amount and paid installments
      final newRemaining = (debt.remainingAmount - amount).clamp(0.0, debt.totalAmount);
      final newPaidInstallments = isExtra ? debt.paidInstallments : debt.paidInstallments + 1;
      final newStatus = newRemaining <= 0 ? DebtStatus.completed : debt.status;

      final updatedDebt = debt.copyWith(
        remainingAmount: newRemaining,
        paidInstallments: newPaidInstallments,
        status: newStatus,
        endDate: newRemaining <= 0 ? DateTime.now() : debt.endDate,
      );

      await updateDebt(updatedDebt);
    } catch (e) {
      emit(DebtsError('فشل تسجيل دفعة القسط: ${e.toString()}'));
    }
  }

  List<DebtInsight> _calculateInsights(DebtEntity debt) {
    if (debt.remainingAmount <= 0 || debt.monthlyPayment <= 0) return [];

    final extraOptions = [100.0, 500.0, 1000.0];
    final insights = <DebtInsight>[];

    // Baseline: no extra payment
    final (baseMonths, baseInterest) = _simulate(
      debt.remainingAmount,
      debt.monthlyPayment,
      debt.interestRate,
      0.0,
    );

    if (baseMonths == 999) return []; // Cannot pay off with baseline

    for (final extra in extraOptions) {
      final (months, interest) = _simulate(
        debt.remainingAmount,
        debt.monthlyPayment,
        debt.interestRate,
        extra,
      );

      if (months < baseMonths && months != 999) {
        final monthsSaved = baseMonths - months;
        final interestSaved = baseInterest - interest;
        final newEndDate = DateTime.now().add(Duration(days: months * 30));

        insights.add(DebtInsight(
          extraPaymentAmount: extra,
          monthsSaved: monthsSaved,
          interestSaved: interestSaved.clamp(0.0, double.infinity),
          newEndDate: newEndDate,
        ));
      }
    }

    return insights;
  }

  // Returns (months, totalInterestPaid)
  (int, double) _simulate(
    double remaining,
    double monthlyPay,
    double annualInterest,
    double extra,
  ) {
    double balance = remaining;
    double monthlyRate = annualInterest / 12 / 100;
    int months = 0;
    double totalInterest = 0;

    while (balance > 0 && months < 360) {
      double interest = balance * monthlyRate;
      totalInterest += interest;
      double payment = monthlyPay + extra;
      if (payment > balance + interest) {
        payment = balance + interest;
      }
      double principal = payment - interest;
      if (principal <= 0) {
        return (999, 999999.0);
      }
      balance -= principal;
      months++;
    }
    return (months, totalInterest);
  }
}
