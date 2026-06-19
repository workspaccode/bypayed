import 'package:bloc/bloc.dart';
import 'package:bypayed/core/services/notification_service.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:bypayed/features/income/domain/repositories/income_repository.dart';
import 'package:bypayed/features/income/presentation/cubit/income_state.dart';

class IncomeCubit extends Cubit<IncomeState> {
  final IncomeRepository repository;
  final NotificationService _notificationService;

  IncomeCubit(this.repository, this._notificationService)
      : super(IncomeInitial());

  Future<void> loadIncome() async {
    emit(IncomeLoading());
    try {
      final sources = await repository.getIncomeSources();
      final summary = await repository.getIncomeSummary();
      emit(IncomeLoaded(sources: sources, summary: summary));
    } catch (e) {
      emit(IncomeError(e.toString()));
    }
  }

  Future<void> addIncomeSource(IncomeSourceEntity source) async {
    emit(IncomeLoading());
    try {
      await repository.addIncomeSource(source);

      // Schedule salary day notification if recurring with a dayOfMonth
      if (source.isRecurring && source.dayOfMonth != null) {
        await _notificationService.scheduleSalaryDayReminder(
          incomeId: source.id,
          sourceName: source.name,
          dayOfMonth: source.dayOfMonth!,
        );
      }

      await _reload();
    } catch (e) {
      emit(IncomeError(e.toString()));
    }
  }

  Future<void> updateIncomeSource(IncomeSourceEntity source) async {
    emit(IncomeLoading());
    try {
      await repository.updateIncomeSource(source);
      await _reload();
    } catch (e) {
      emit(IncomeError(e.toString()));
    }
  }

  Future<void> deleteIncomeSource(int id) async {
    emit(IncomeLoading());
    try {
      await repository.deleteIncomeSource(id);
      await _reload();
    } catch (e) {
      emit(IncomeError(e.toString()));
    }
  }

  /// Silent reload without emitting loading state — used by other cubits.
  Future<void> silentReload() async {
    try {
      final sources = await repository.getIncomeSources();
      final summary = await repository.getIncomeSummary();
      emit(IncomeLoaded(sources: sources, summary: summary));
    } catch (_) {}
  }

  Future<void> _reload() async {
    try {
      final sources = await repository.getIncomeSources();
      final summary = await repository.getIncomeSummary();
      emit(IncomeLoaded(sources: sources, summary: summary));
    } catch (e) {
      emit(IncomeError(e.toString()));
    }
  }
}
