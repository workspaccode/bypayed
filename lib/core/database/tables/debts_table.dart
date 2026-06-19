import 'package:drift/drift.dart';

class DebtsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  RealColumn get totalAmount => real()();
  RealColumn get remainingAmount => real()();
  RealColumn get monthlyPayment => real()();
  IntColumn get totalInstallments => integer()();
  IntColumn get paidInstallments =>
      integer().withDefault(const Constant(0))();
  RealColumn get interestRate =>
      real().withDefault(const Constant(0.0))();
  IntColumn get dueDayOfMonth => integer()();
  TextColumn get status =>
      text().withDefault(const Constant('active'))(); // active, completed, paused
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  BoolColumn get snoozedNotification =>
      boolean().withDefault(const Constant(false))();
}
