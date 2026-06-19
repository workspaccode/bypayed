import 'package:bypayed/core/database/app_database.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';

class IncomeModel {
  final int id;
  final String name;
  final double amount;
  final IncomeType type;
  final String? tag;
  final int? dayOfMonth;
  final bool isRecurring;
  final DateTime createdAt;

  const IncomeModel({
    required this.id,
    required this.name,
    required this.amount,
    required this.type,
    this.tag,
    this.dayOfMonth,
    this.isRecurring = true,
    required this.createdAt,
  });

  factory IncomeModel.fromDrift(IncomeSourcesTableData data) {
    return IncomeModel(
      id: data.id,
      name: data.name,
      amount: data.amount,
      type: _typeFromString(data.type),
      tag: data.tag,
      dayOfMonth: data.dayOfMonth,
      isRecurring: data.isRecurring,
      createdAt: data.createdAt,
    );
  }

  IncomeSourceEntity toEntity() {
    return IncomeSourceEntity(
      id: id,
      name: name,
      amount: amount,
      type: type,
      tag: tag,
      dayOfMonth: dayOfMonth,
      isRecurring: isRecurring,
      createdAt: createdAt,
    );
  }

  factory IncomeModel.fromEntity(IncomeSourceEntity entity) {
    return IncomeModel(
      id: entity.id,
      name: entity.name,
      amount: entity.amount,
      type: entity.type,
      tag: entity.tag,
      dayOfMonth: entity.dayOfMonth,
      isRecurring: entity.isRecurring,
      createdAt: entity.createdAt,
    );
  }

  static IncomeType _typeFromString(String value) {
    switch (value) {
      case 'salary':
        return IncomeType.salary;
      case 'freelance':
        return IncomeType.freelance;
      case 'investment':
        return IncomeType.investment;
      case 'bonus':
        return IncomeType.bonus;
      case 'gift':
        return IncomeType.gift;
      default:
        return IncomeType.other;
    }
  }
}
