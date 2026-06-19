import 'package:bypayed/features/debts/domain/entities/debt_entity.dart';
import 'package:bypayed/features/debts/domain/entities/debt_insight.dart';

abstract class DebtsState {}

class DebtsInitial extends DebtsState {}

class DebtsLoading extends DebtsState {}

class DebtsLoaded extends DebtsState {
  final List<DebtEntity> activeDebts;
  final List<DebtEntity> allDebts;
  final List<DebtEntity> snowballDebts;
  final List<DebtEntity> avalancheDebts;
  final double totalDebtAmount;
  final double totalRemainingAmount;
  final double totalMonthlyPayment;
  // Map of debt ID to list of payoff insights (for different extra payment values)
  final Map<int, List<DebtInsight>> earlyPayoffInsights;

  DebtsLoaded({
    required this.activeDebts,
    required this.allDebts,
    required this.snowballDebts,
    required this.avalancheDebts,
    required this.totalDebtAmount,
    required this.totalRemainingAmount,
    required this.totalMonthlyPayment,
    required this.earlyPayoffInsights,
  });
}

class DebtsError extends DebtsState {
  final String message;
  DebtsError(this.message);
}
