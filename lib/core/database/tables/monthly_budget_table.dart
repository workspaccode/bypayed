import 'package:drift/drift.dart';

class MonthlyBudgetTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get monthlyLimit => real()();
  IntColumn get year => integer()();
  IntColumn get month => integer()();
  BoolColumn get rolloverEnabled =>
      boolean().withDefault(const Constant(false))();
  RealColumn get rolloverAmount =>
      real().withDefault(const Constant(0.0))();
}
