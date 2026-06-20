import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';

class GoalModel {
  final int id;
  final String name;
  final String icon;
  final String colorHex;
  final double targetAmount;
  final double currentAmount;
  final int priority;
  final double monthlyAllocation;
  final DateTime? deadline;
  final GoalType type;
  final bool isAutoDeduct;
  final GoalStatus status;
  final DateTime createdAt;

  const GoalModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.colorHex,
    required this.targetAmount,
    required this.currentAmount,
    required this.priority,
    required this.monthlyAllocation,
    this.deadline,
    required this.type,
    this.isAutoDeduct = true,
    required this.status,
    required this.createdAt,
  });

  factory GoalModel.fromDrift(GoalsTableData data) {
    return GoalModel(
      id: data.id,
      name: data.name,
      icon: data.icon,
      colorHex: data.colorHex,
      targetAmount: data.targetAmount,
      currentAmount: data.currentAmount,
      priority: data.priority,
      monthlyAllocation: data.monthlyAllocation,
      deadline: data.deadline,
      type: _typeFromString(data.type),
      isAutoDeduct: data.isAutoDeduct,
      status: _statusFromString(data.status),
      createdAt: data.createdAt,
    );
  }

  GoalEntity toEntity() {
    return GoalEntity(
      id: id,
      name: name,
      icon: icon,
      colorHex: colorHex,
      targetAmount: targetAmount,
      currentAmount: currentAmount,
      priority: priority,
      monthlyAllocation: monthlyAllocation,
      deadline: deadline,
      type: type,
      isAutoDeduct: isAutoDeduct,
      status: status,
      createdAt: createdAt,
    );
  }

  factory GoalModel.fromEntity(GoalEntity entity) {
    return GoalModel(
      id: entity.id,
      name: entity.name,
      icon: entity.icon,
      colorHex: entity.colorHex,
      targetAmount: entity.targetAmount,
      currentAmount: entity.currentAmount,
      priority: entity.priority,
      monthlyAllocation: entity.monthlyAllocation,
      deadline: entity.deadline,
      type: entity.type,
      isAutoDeduct: entity.isAutoDeduct,
      status: entity.status,
      createdAt: entity.createdAt,
    );
  }

  static GoalType _typeFromString(String value) {
    switch (value) {
      case 'rent':
        return GoalType.rent;
      case 'travel':
        return GoalType.travel;
      case 'tech':
        return GoalType.tech;
      case 'emergency':
        return GoalType.emergency;
      case 'family':
        return GoalType.family;
      case 'custom':
      default:
        return GoalType.custom;
    }
  }

  static GoalStatus _statusFromString(String value) {
    switch (value) {
      case 'completed':
        return GoalStatus.completed;
      case 'paused':
        return GoalStatus.paused;
      case 'active':
      default:
        return GoalStatus.active;
    }
  }
}
