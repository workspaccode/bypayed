import 'package:drift/drift.dart';

class IncomeSourcesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  RealColumn get amount => real()();
  TextColumn get type => text()(); // salary, freelance, investment, bonus, gift, other
  TextColumn get tag => text().nullable()();
  IntColumn get dayOfMonth => integer().nullable()();
  BoolColumn get isRecurring =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
}
