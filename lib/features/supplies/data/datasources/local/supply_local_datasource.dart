import 'package:bypayed/core/database/app_database.dart';

abstract class SupplyLocalDatasource {
  Future<List<SuppliesTableData>> getActiveSupplies();
  Future<List<SuppliesTableData>> getSuppliesByCategory(String category);
  Future<int> addSupply(SuppliesTableCompanion entry);
  Future<void> updateSupply(SuppliesTableCompanion entry);
  Future<void> deleteSupply(int id);
  Future<double> getTotalFixedSupplies();
  Future<SuppliesTableData?> getSupplyById(int id);
}
