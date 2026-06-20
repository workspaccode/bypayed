import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/core/services/notification_service.dart';
import 'package:bypayed/features/supplies/data/models/supply_model.dart';
import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';
import 'package:bypayed/features/supplies/domain/repositories/supply_repository.dart';
import 'package:drift/drift.dart';
import '../datasources/local/supply_local_datasource.dart';

class SupplyRepositoryImpl implements SupplyRepository {
  final SupplyLocalDatasource _localDatasource;
  final NotificationService _notificationService;

  SupplyRepositoryImpl(this._localDatasource, this._notificationService);

  @override
  Future<List<SupplyEntity>> getActiveSupplies() async {
    final list = await _localDatasource.getActiveSupplies();
    return list.map((d) => SupplyModel.fromDrift(d).toEntity()).toList();
  }

  @override
  Future<List<SupplyEntity>> getSuppliesByCategory(SupplyCategory category) async {
    final list = await _localDatasource.getSuppliesByCategory(category.name);
    return list.map((d) => SupplyModel.fromDrift(d).toEntity()).toList();
  }

  @override
  Future<int> addSupply(SupplyEntity supply) async {
    final companion = SuppliesTableCompanion.insert(
      name: supply.name,
      category: supply.category.name,
      cost: supply.cost,
      recurrence: supply.recurrence.name,
      nextDueDate: Value(supply.nextDueDate),
      lastPaidDate: Value(supply.lastPaidDate),
      isActive: Value(supply.isActive),
      isAutoDeduct: Value(supply.isAutoDeduct),
      linkedGoalId: Value(supply.linkedGoalId),
      notes: Value(supply.notes),
    );
    final id = await _localDatasource.addSupply(companion);
    if (supply.isActive && supply.nextDueDate != null) {
      await _notificationService.scheduleSupplyReminder(
        supplyId: id,
        supplyName: supply.name,
        nextDueDate: supply.nextDueDate!,
        cost: supply.cost,
      );
    }
    return id;
  }

  @override
  Future<void> updateSupply(SupplyEntity supply) async {
    final companion = SuppliesTableCompanion(
      id: Value(supply.id),
      name: Value(supply.name),
      category: Value(supply.category.name),
      cost: Value(supply.cost),
      recurrence: Value(supply.recurrence.name),
      nextDueDate: Value(supply.nextDueDate),
      lastPaidDate: Value(supply.lastPaidDate),
      isActive: Value(supply.isActive),
      isAutoDeduct: Value(supply.isAutoDeduct),
      linkedGoalId: Value(supply.linkedGoalId),
      notes: Value(supply.notes),
    );
    await _localDatasource.updateSupply(companion);
    
    // Refresh reminder
    await _notificationService.cancelSupplyReminder(supply.id);
    if (supply.isActive && supply.nextDueDate != null) {
      await _notificationService.scheduleSupplyReminder(
        supplyId: supply.id,
        supplyName: supply.name,
        nextDueDate: supply.nextDueDate!,
        cost: supply.cost,
      );
    }
  }

  @override
  Future<void> deleteSupply(int id) async {
    await _notificationService.cancelSupplyReminder(id);
    await _localDatasource.deleteSupply(id);
  }

  @override
  Future<double> getTotalFixedSupplies() {
    return _localDatasource.getTotalFixedSupplies();
  }

  @override
  Future<void> markAsPaid(int id) async {
    final currentData = await _localDatasource.getSupplyById(id);
    if (currentData == null) return;

    final supply = SupplyModel.fromDrift(currentData).toEntity();
    final today = DateTime.now();
    
    DateTime? nextDate;
    bool active = supply.isActive;
    
    if (supply.nextDueDate != null) {
      nextDate = _calculateNextDueDate(supply.nextDueDate!, supply.recurrence);
      if (nextDate == null) {
        // One-time supply is set to inactive after paying
        active = false;
      }
    } else {
      nextDate = _calculateNextDueDate(today, supply.recurrence);
      if (nextDate == null) {
        active = false;
      }
    }

    final updatedSupply = supply.copyWith(
      lastPaidDate: today,
      nextDueDate: nextDate,
      isActive: active,
    );

    await updateSupply(updatedSupply);
  }

  DateTime? _calculateNextDueDate(DateTime current, SupplyRecurrence recurrence) {
    switch (recurrence) {
      case SupplyRecurrence.monthly:
        var nextYear = current.year;
        var nextMonth = current.month + 1;
        if (nextMonth > 12) {
          nextMonth = 1;
          nextYear++;
        }
        final daysInNextMonth = DateTime(nextYear, nextMonth + 1, 0).day;
        final nextDay = current.day > daysInNextMonth ? daysInNextMonth : current.day;
        return DateTime(nextYear, nextMonth, nextDay, current.hour, current.minute);
        
      case SupplyRecurrence.quarterly:
        var nextYear = current.year;
        var nextMonth = current.month + 3;
        while (nextMonth > 12) {
          nextMonth -= 12;
          nextYear++;
        }
        final daysInNextMonth = DateTime(nextYear, nextMonth + 1, 0).day;
        final nextDay = current.day > daysInNextMonth ? daysInNextMonth : current.day;
        return DateTime(nextYear, nextMonth, nextDay, current.hour, current.minute);

      case SupplyRecurrence.yearly:
        var nextYear = current.year + 1;
        var nextMonth = current.month;
        final daysInNextMonth = DateTime(nextYear, nextMonth + 1, 0).day;
        final nextDay = current.day > daysInNextMonth ? daysInNextMonth : current.day;
        return DateTime(nextYear, nextMonth, nextDay, current.hour, current.minute);

      case SupplyRecurrence.oneTime:
        return null;
    }
  }
}
