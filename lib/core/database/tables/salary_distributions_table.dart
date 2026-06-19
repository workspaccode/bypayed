import 'package:drift/drift.dart';

class SalaryDistributionsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get distributionDate => dateTime()();
  RealColumn get totalSalary => real()();
  RealColumn get totalDebts => real()();
  RealColumn get totalGoals => real()();
  RealColumn get totalSupplies => real()();
  RealColumn get freeBalance => real()();
  TextColumn get detailsJson => text()();
}
