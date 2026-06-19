import 'package:drift/drift.dart';

import 'goals_table.dart';

class GoalContributionsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get goalId => integer().references(GoalsTable, #id)();
  RealColumn get amount => real()();
  DateTimeColumn get date => dateTime()();
  TextColumn get source => text()(); // salary_auto, manual, rollover
}
