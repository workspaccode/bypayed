import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';

abstract class SupplyRepository {
  Future<List<SupplyEntity>> getActiveSupplies();
  Future<List<SupplyEntity>> getSuppliesByCategory(SupplyCategory category);
  Future<int> addSupply(SupplyEntity supply);
  Future<void> updateSupply(SupplyEntity supply);
  Future<void> deleteSupply(int id);
  Future<double> getTotalFixedSupplies();
  Future<void> markAsPaid(int id);
}
