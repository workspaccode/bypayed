import 'package:drift/drift.dart';

class GoalsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get icon => text()();
  TextColumn get colorHex => text()();
  RealColumn get targetAmount => real()();
  RealColumn get currentAmount =>
      real().withDefault(const Constant(0.0))();
  IntColumn get priority => integer()();
  RealColumn get monthlyAllocation =>
      real().withDefault(const Constant(0.0))();
  DateTimeColumn get deadline => dateTime().nullable()();
  TextColumn get type =>
      text()(); // rent, travel, tech, emergency, family, custom
  BoolColumn get isAutoDeduct =>
      boolean().withDefault(const Constant(true))();
  TextColumn get status =>
      text().withDefault(const Constant('active'))(); // active, completed, paused
  DateTimeColumn get createdAt => dateTime()();
}
