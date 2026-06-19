import 'package:bypayed/features/budget/domain/entities/budget_entity.dart';

abstract class BudgetState {}

class BudgetInitial extends BudgetState {}

class BudgetLoading extends BudgetState {}

class BudgetLoaded extends BudgetState {
  final BudgetEntity budget;
  final List<SmartSuggestion> suggestions;

  BudgetLoaded({
    required this.budget,
    required this.suggestions,
  });
}

class BudgetEmpty extends BudgetState {
  final int year;
  final int month;
  BudgetEmpty({required this.year, required this.month});
}

class BudgetError extends BudgetState {
  final String message;
  BudgetError(this.message);
}
