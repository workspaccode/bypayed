import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';

class SupplyModel {
  final int id;
  final String name;
  final SupplyCategory category;
  final double cost;
  final SupplyRecurrence recurrence;
  final DateTime? nextDueDate;
  final DateTime? lastPaidDate;
  final bool isActive;
  final bool isAutoDeduct;
  final int? linkedGoalId;
  final String? notes;

  const SupplyModel({
    required this.id,
    required this.name,
    required this.category,
    required this.cost,
    required this.recurrence,
    this.nextDueDate,
    this.lastPaidDate,
    this.isActive = true,
    this.isAutoDeduct = false,
    this.linkedGoalId,
    this.notes,
  });

  factory SupplyModel.fromDrift(SuppliesTableData data) {
    return SupplyModel(
      id: data.id,
      name: data.name,
      category: _categoryFromString(data.category),
      cost: data.cost,
      recurrence: _recurrenceFromString(data.recurrence),
      nextDueDate: data.nextDueDate,
      lastPaidDate: data.lastPaidDate,
      isActive: data.isActive,
      isAutoDeduct: data.isAutoDeduct,
      linkedGoalId: data.linkedGoalId,
      notes: data.notes,
    );
  }

  SupplyEntity toEntity() {
    return SupplyEntity(
      id: id,
      name: name,
      category: category,
      cost: cost,
      recurrence: recurrence,
      nextDueDate: nextDueDate,
      lastPaidDate: lastPaidDate,
      isActive: isActive,
      isAutoDeduct: isAutoDeduct,
      linkedGoalId: linkedGoalId,
      notes: notes,
    );
  }

  factory SupplyModel.fromEntity(SupplyEntity entity) {
    return SupplyModel(
      id: entity.id,
      name: entity.name,
      category: entity.category,
      cost: entity.cost,
      recurrence: entity.recurrence,
      nextDueDate: entity.nextDueDate,
      lastPaidDate: entity.lastPaidDate,
      isActive: entity.isActive,
      isAutoDeduct: entity.isAutoDeduct,
      linkedGoalId: entity.linkedGoalId,
      notes: entity.notes,
    );
  }

  static SupplyCategory _categoryFromString(String value) {
    switch (value) {
      case 'personal':
        return SupplyCategory.personal;
      case 'work':
        return SupplyCategory.work;
      case 'home':
      default:
        return SupplyCategory.home;
    }
  }

  static SupplyRecurrence _recurrenceFromString(String value) {
    switch (value) {
      case 'monthly':
        return SupplyRecurrence.monthly;
      case 'quarterly':
        return SupplyRecurrence.quarterly;
      case 'yearly':
        return SupplyRecurrence.yearly;
      case 'one_time':
      case 'oneTime':
      default:
        return SupplyRecurrence.oneTime;
    }
  }
}
