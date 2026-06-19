import 'package:drift/drift.dart';

import 'monthly_budget_table.dart';

class CategoryBudgetTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get budgetId =>
      integer().references(MonthlyBudgetTable, #id)();
  TextColumn get category => text()();
  RealColumn get limitAmount => real()();
}
