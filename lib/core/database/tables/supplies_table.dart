import 'package:drift/drift.dart';

import 'goals_table.dart';

class SuppliesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get category => text()(); // personal, work, home
  RealColumn get cost => real()();
  TextColumn get recurrence =>
      text()(); // monthly, quarterly, yearly, one_time
  DateTimeColumn get nextDueDate => dateTime().nullable()();
  DateTimeColumn get lastPaidDate => dateTime().nullable()();
  BoolColumn get isActive =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get isAutoDeduct =>
      boolean().withDefault(const Constant(false))();
  IntColumn get linkedGoalId =>
      integer().nullable().references(GoalsTable, #id)();
  TextColumn get notes => text().nullable()();
}
