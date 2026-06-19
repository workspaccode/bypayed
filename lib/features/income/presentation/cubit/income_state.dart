import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:bypayed/features/income/domain/entities/income_summary.dart';

abstract class IncomeState {}

class IncomeInitial extends IncomeState {}

class IncomeLoading extends IncomeState {}

class IncomeLoaded extends IncomeState {
  final List<IncomeSourceEntity> sources;
  final IncomeSummary summary;

  IncomeLoaded({
    required this.sources,
    required this.summary,
  });
}

class IncomeError extends IncomeState {
  final String message;
  IncomeError(this.message);
}

class IncomeSourceAdded extends IncomeState {}

class IncomeSourceUpdated extends IncomeState {}

class IncomeSourceDeleted extends IncomeState {}
