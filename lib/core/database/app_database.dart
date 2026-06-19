import 'dart:io';

import 'package:bypayed/core/constants/category_colors.dart';
import 'package:bypayed/features/analytics/domain/entities/category_breakdown.dart';
import 'package:bypayed/features/analytics/domain/entities/period_spending.dart';
import 'package:bypayed/features/analytics/domain/entities/summary_result.dart';
import 'package:bypayed/features/expenses/data/models/transaction_model.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

import 'tables/category_budget_table.dart';
import 'tables/debts_table.dart';
import 'tables/goal_contributions_table.dart';
import 'tables/goals_table.dart';
import 'tables/income_sources_table.dart';
import 'tables/installment_payments_table.dart';
import 'tables/monthly_budget_table.dart';
import 'tables/salary_distributions_table.dart';
import 'tables/supplies_table.dart';
import 'tables/transactions_table.dart';

part 'app_database.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File('${dbFolder.path}/bypayed.db');

    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [
  TransactionsTable,
  IncomeSourcesTable,
  DebtsTable,
  InstallmentPaymentsTable,
  MonthlyBudgetTable,
  CategoryBudgetTable,
  GoalsTable,
  GoalContributionsTable,
  SuppliesTable,
  SalaryDistributionsTable,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(incomeSourcesTable);
            await m.createTable(debtsTable);
            await m.createTable(installmentPaymentsTable);
            await m.createTable(monthlyBudgetTable);
            await m.createTable(categoryBudgetTable);
            await m.createTable(goalsTable);
            await m.createTable(goalContributionsTable);
            await m.createTable(suppliesTable);
            await m.createTable(salaryDistributionsTable);
          }
        },
      );

  // ════════════════════════════════════════════
  // ── Transactions (existing) ──
  // ════════════════════════════════════════════

  Future<List<TransactionsTableData>> getTransactions() {
    return select(transactionsTable).get();
  }

  Future<void> addTransaction(TransactionModel model) async {
    await into(transactionsTable).insert(
      TransactionsTableCompanion.insert(
        note: model.note,
        amount: model.amount,
        date: model.date,
        category: model.category.name,
        type: model.type.name,
      ),
    );
  }

  Future<void> deleteTransaction(int id) async {
    await (delete(transactionsTable)..where((t) => t.id.equals(id))).go();
  }

  Future<void> updateTransaction(TransactionModel model) async {
    await update(transactionsTable).replace(
      TransactionsTableCompanion(
        id: Value(model.id),
        note: Value(model.note),
        amount: Value(model.amount),
        date: Value(model.date),
        category: Value(model.category.name),
        type: Value(model.type.name),
      ),
    );
  }

  Future<void> clearTransactions() async {
    await delete(transactionsTable).go();
  }

  Future<SummaryResult> getSummary({DateTime? startDate, DateTime? endDate}) {
    var query = select(transactionsTable);
    return query.get().then((transactions) {
      final filtered = _filterByDate(transactions, startDate, endDate);
      double totalIncome = 0;
      double totalExpense = 0;

      for (var transaction in filtered) {
        if (transaction.type == 'income') {
          totalIncome += transaction.amount;
        } else if (transaction.type == 'expense') {
          totalExpense += transaction.amount;
        }
      }

      return SummaryResult(
        totalIncome: totalIncome,
        totalExpense: totalExpense,
        balance: totalIncome - totalExpense,
      );
    });
  }

  Future<List<CategoryBreakdown>> getCategoryBreakdown({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    var query = select(transactionsTable);
    return query.get().then((transactions) {
      final filtered = _filterByDate(transactions, startDate, endDate);
      final Map<String, double> categoryTotals = {};

      for (var transaction in filtered) {
        if (transaction.type == 'expense') {
          categoryTotals.update(
            transaction.category,
            (value) => value + transaction.amount,
            ifAbsent: () => transaction.amount,
          );
        }
      }

      final totalExpenses = categoryTotals.values.fold(
        0.0,
        (sum, amount) => sum + amount,
      );

      final result = categoryTotals.entries.map((entry) {
        final percentage = totalExpenses > 0
            ? (entry.value / totalExpenses) * 100
            : 0.0;

        return CategoryBreakdown(
          category: entry.key,
          amount: entry.value,
          percentage: percentage,
          color: CategoryColors.getColor(entry.key),
        );
      }).toList();

      result.sort((a, b) => b.amount.compareTo(a.amount));
      return result;
    });
  }

  Future<List<PeriodSpending>> getSpendingTrend({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    var query = select(transactionsTable);
    return query.get().then((transactions) {
      final filtered = _filterByDate(transactions, startDate, endDate);
      final Map<String, double> monthlyTotals = {};

      for (var transaction in filtered) {
        if (transaction.type == 'expense') {
          final month =
              '${transaction.date.year}-${transaction.date.month.toString().padLeft(2, '0')}';
          monthlyTotals.update(
            month,
            (value) => value + transaction.amount,
            ifAbsent: () => transaction.amount,
          );
        }
      }

      final result = monthlyTotals.entries.map((entry) {
        return PeriodSpending(label: entry.key, amount: entry.value);
      }).toList();

      result.sort((a, b) => a.label.compareTo(b.label));
      return result;
    });
  }

  List<TransactionsTableData> _filterByDate(
    List<TransactionsTableData> transactions,
    DateTime? startDate,
    DateTime? endDate,
  ) {
    if (startDate == null && endDate == null) {
      return transactions;
    }
    return transactions.where((t) {
      final date = t.date;
      if (startDate != null && date.isBefore(startDate)) {
        return false;
      }
      if (endDate != null && date.isAfter(endDate)) {
        return false;
      }
      return true;
    }).toList();
  }

  // ════════════════════════════════════════════
  // ── Income Sources ──
  // ════════════════════════════════════════════

  Future<List<IncomeSourcesTableData>> getIncomeSources() {
    return (select(incomeSourcesTable)
          ..orderBy([(t) => OrderingTerm.asc(t.dayOfMonth)]))
        .get();
  }

  Future<int> addIncomeSource(IncomeSourcesTableCompanion entry) {
    return into(incomeSourcesTable).insert(entry);
  }

  Future<void> updateIncomeSource(IncomeSourcesTableCompanion entry) {
    return (update(incomeSourcesTable)
          ..where((t) => t.id.equals(entry.id.value)))
        .write(entry);
  }

  Future<void> deleteIncomeSource(int id) {
    return (delete(incomeSourcesTable)..where((t) => t.id.equals(id))).go();
  }

  Future<double> getTotalMonthlyIncome() async {
    final sources = await getIncomeSources();
    return sources
        .where((s) => s.isRecurring)
        .fold<double>(0.0, (sum, s) => sum + s.amount);
  }

  // ════════════════════════════════════════════
  // ── Debts ──
  // ════════════════════════════════════════════

  Future<List<DebtsTableData>> getActiveDebts() {
    return (select(debtsTable)
          ..where((t) => t.status.equals('active'))
          ..orderBy([(t) => OrderingTerm.asc(t.dueDayOfMonth)]))
        .get();
  }

  Future<List<DebtsTableData>> getAllDebts() {
    return (select(debtsTable)
          ..orderBy([(t) => OrderingTerm.desc(t.startDate)]))
        .get();
  }

  Future<int> addDebt(DebtsTableCompanion entry) {
    return into(debtsTable).insert(entry);
  }

  Future<void> updateDebt(DebtsTableCompanion entry) {
    return (update(debtsTable)..where((t) => t.id.equals(entry.id.value)))
        .write(entry);
  }

  Future<void> deleteDebt(int id) {
    return (delete(debtsTable)..where((t) => t.id.equals(id))).go();
  }

  // ── Installment Payments ──

  Future<List<InstallmentPaymentsTableData>> getPaymentsForDebt(int debtId) {
    return (select(installmentPaymentsTable)
          ..where((t) => t.debtId.equals(debtId))
          ..orderBy([(t) => OrderingTerm.desc(t.paidDate)]))
        .get();
  }

  Future<int> addInstallmentPayment(InstallmentPaymentsTableCompanion entry) {
    return into(installmentPaymentsTable).insert(entry);
  }

  // ════════════════════════════════════════════
  // ── Budget ──
  // ════════════════════════════════════════════

  Future<MonthlyBudgetTableData?> getBudgetForMonth(int year, int month) {
    return (select(monthlyBudgetTable)
          ..where((t) => t.year.equals(year) & t.month.equals(month)))
        .getSingleOrNull();
  }

  Future<int> addMonthlyBudget(MonthlyBudgetTableCompanion entry) {
    return into(monthlyBudgetTable).insert(entry);
  }

  Future<void> updateMonthlyBudget(MonthlyBudgetTableCompanion entry) {
    return (update(monthlyBudgetTable)
          ..where((t) => t.id.equals(entry.id.value)))
        .write(entry);
  }

  Future<List<CategoryBudgetTableData>> getCategoryBudgets(int budgetId) {
    return (select(categoryBudgetTable)
          ..where((t) => t.budgetId.equals(budgetId)))
        .get();
  }

  Future<int> addCategoryBudget(CategoryBudgetTableCompanion entry) {
    return into(categoryBudgetTable).insert(entry);
  }

  Future<void> deleteCategoryBudgets(int budgetId) {
    return (delete(categoryBudgetTable)
          ..where((t) => t.budgetId.equals(budgetId)))
        .go();
  }

  // ════════════════════════════════════════════
  // ── Goals ──
  // ════════════════════════════════════════════

  Future<List<GoalsTableData>> getActiveGoals() {
    return (select(goalsTable)
          ..where((t) => t.status.equals('active'))
          ..orderBy([(t) => OrderingTerm.asc(t.priority)]))
        .get();
  }

  Stream<List<GoalsTableData>> watchAllGoals() {
    return (select(goalsTable)
          ..orderBy([(t) => OrderingTerm.asc(t.priority)]))
        .watch();
  }

  Future<List<GoalsTableData>> getAllGoals() {
    return (select(goalsTable)
          ..orderBy([(t) => OrderingTerm.asc(t.priority)]))
        .get();
  }

  Future<int> addGoal(GoalsTableCompanion entry) {
    return into(goalsTable).insert(entry);
  }

  Future<void> updateGoal(GoalsTableCompanion entry) {
    return (update(goalsTable)..where((t) => t.id.equals(entry.id.value)))
        .write(entry);
  }

  Future<void> deleteGoal(int id) {
    return (delete(goalsTable)..where((t) => t.id.equals(id))).go();
  }

  Future<double> getTotalGoalAllocations() async {
    final goals = await getActiveGoals();
    return goals.fold<double>(0.0, (sum, g) => sum + g.monthlyAllocation);
  }

  // ── Goal Contributions ──

  Future<List<GoalContributionsTableData>> getContributionsForGoal(
      int goalId) {
    return (select(goalContributionsTable)
          ..where((t) => t.goalId.equals(goalId))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .get();
  }

  Future<int> addGoalContribution(GoalContributionsTableCompanion entry) {
    return into(goalContributionsTable).insert(entry);
  }

  // ════════════════════════════════════════════
  // ── Supplies ──
  // ════════════════════════════════════════════

  Future<List<SuppliesTableData>> getActiveSupplies() {
    return (select(suppliesTable)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.nextDueDate)]))
        .get();
  }

  Future<List<SuppliesTableData>> getSuppliesByCategory(String category) {
    return (select(suppliesTable)
          ..where(
              (t) => t.category.equals(category) & t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.nextDueDate)]))
        .get();
  }

  Future<int> addSupply(SuppliesTableCompanion entry) {
    return into(suppliesTable).insert(entry);
  }

  Future<void> updateSupply(SuppliesTableCompanion entry) {
    return (update(suppliesTable)
          ..where((t) => t.id.equals(entry.id.value)))
        .write(entry);
  }

  Future<void> deleteSupply(int id) {
    return (delete(suppliesTable)..where((t) => t.id.equals(id))).go();
  }

  Future<double> getTotalFixedSupplies() async {
    final supplies = await getActiveSupplies();
    return supplies
        .where((s) => s.isAutoDeduct)
        .fold<double>(0.0, (sum, s) => sum + s.cost);
  }

  // ════════════════════════════════════════════
  // ── Salary Distributions ──
  // ════════════════════════════════════════════

  Future<List<SalaryDistributionsTableData>> getSalaryDistributions() {
    return (select(salaryDistributionsTable)
          ..orderBy([(t) => OrderingTerm.desc(t.distributionDate)]))
        .get();
  }

  Future<int> addSalaryDistribution(
      SalaryDistributionsTableCompanion entry) {
    return into(salaryDistributionsTable).insert(entry);
  }
}
