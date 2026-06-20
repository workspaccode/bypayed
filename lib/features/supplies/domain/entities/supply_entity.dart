enum SupplyCategory { personal, work, home }

enum SupplyRecurrence { monthly, quarterly, yearly, oneTime }

class SupplyEntity {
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

  const SupplyEntity({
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

  SupplyEntity copyWith({
    int? id,
    String? name,
    SupplyCategory? category,
    double? cost,
    SupplyRecurrence? recurrence,
    DateTime? nextDueDate,
    DateTime? lastPaidDate,
    bool? isActive,
    bool? isAutoDeduct,
    int? linkedGoalId,
    String? notes,
  }) {
    return SupplyEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      cost: cost ?? this.cost,
      recurrence: recurrence ?? this.recurrence,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      lastPaidDate: lastPaidDate ?? this.lastPaidDate,
      isActive: isActive ?? this.isActive,
      isAutoDeduct: isAutoDeduct ?? this.isAutoDeduct,
      linkedGoalId: linkedGoalId ?? this.linkedGoalId,
      notes: notes ?? this.notes,
    );
  }
}
