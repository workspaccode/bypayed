import 'package:drift/drift.dart';

import 'debts_table.dart';

class InstallmentPaymentsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get debtId => integer().references(DebtsTable, #id)();
  RealColumn get amount => real()();
  DateTimeColumn get paidDate => dateTime()();
  BoolColumn get isExtra =>
      boolean().withDefault(const Constant(false))();
}
