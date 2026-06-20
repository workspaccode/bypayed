import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';
import 'package:bypayed/features/supplies/domain/repositories/supply_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'supplies_state.dart';

class SuppliesCubit extends Cubit<SuppliesState> {
  final SupplyRepository _supplyRepository;

  SuppliesCubit(this._supplyRepository) : super(const SuppliesState());

  Future<void> loadSupplies() async {
    emit(state.copyWith(status: SuppliesStatus.loading));
    try {
      final supplies = await _supplyRepository.getActiveSupplies();
      final totalAuto = supplies
          .where((s) => s.isAutoDeduct)
          .fold<double>(0.0, (sum, s) => sum + s.cost);
      
      emit(state.copyWith(
        supplies: supplies,
        totalAutoDeductCost: totalAuto,
        status: SuppliesStatus.loaded,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: SuppliesStatus.error,
        errorMessage: 'فشل تحميل المستلزمات: ${e.toString()}',
      ));
    }
  }

  Future<void> addSupply(SupplyEntity supply) async {
    try {
      await _supplyRepository.addSupply(supply);
      await loadSupplies();
    } catch (e) {
      emit(state.copyWith(
        status: SuppliesStatus.error,
        errorMessage: 'فشل إضافة المستلزم: ${e.toString()}',
      ));
    }
  }

  Future<void> updateSupply(SupplyEntity supply) async {
    try {
      await _supplyRepository.updateSupply(supply);
      await loadSupplies();
    } catch (e) {
      emit(state.copyWith(
        status: SuppliesStatus.error,
        errorMessage: 'فشل تحديث المستلزم: ${e.toString()}',
      ));
    }
  }

  Future<void> deleteSupply(int id) async {
    try {
      await _supplyRepository.deleteSupply(id);
      await loadSupplies();
    } catch (e) {
      emit(state.copyWith(
        status: SuppliesStatus.error,
        errorMessage: 'فشل حذف المستلزم: ${e.toString()}',
      ));
    }
  }

  Future<void> markAsPaid(int id) async {
    try {
      await _supplyRepository.markAsPaid(id);
      await loadSupplies();
    } catch (e) {
      emit(state.copyWith(
        status: SuppliesStatus.error,
        errorMessage: 'فشل تعليم المستلزم كمدفوع: ${e.toString()}',
      ));
    }
  }
}
