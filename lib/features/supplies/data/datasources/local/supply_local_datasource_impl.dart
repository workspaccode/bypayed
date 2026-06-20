import 'package:bypayed/core/database/app_database.dart';
import 'supply_local_datasource.dart';

class SupplyLocalDatasourceImpl implements SupplyLocalDatasource {
  final AppDatabase _db;

  SupplyLocalDatasourceImpl(this._db);

  @override
  Future<List<SuppliesTableData>> getActiveSupplies() {
    return _db.getActiveSupplies();
  }

  @override
  Future<List<SuppliesTableData>> getSuppliesByCategory(String category) {
    return _db.getSuppliesByCategory(category);
  }

  @override
  Future<int> addSupply(SuppliesTableCompanion entry) {
    return _db.addSupply(entry);
  }

  @override
  Future<void> updateSupply(SuppliesTableCompanion entry) {
    return _db.updateSupply(entry);
  }

  @override
  Future<void> deleteSupply(int id) {
    return _db.deleteSupply(id);
  }

  @override
  Future<double> getTotalFixedSupplies() {
    return _db.getTotalFixedSupplies();
  }

  @override
  Future<SuppliesTableData?> getSupplyById(int id) async {
    final query = _db.select(_db.suppliesTable)..where((t) => t.id.equals(id));
    return query.getSingleOrNull();
  }
}
