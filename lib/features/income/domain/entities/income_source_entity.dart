/// Types of income sources.
enum IncomeType {
  salary,
  freelance,
  investment,
  bonus,
  gift,
  other;

  String get arabicName {
    switch (this) {
      case IncomeType.salary:
        return 'راتب';
      case IncomeType.freelance:
        return 'عمل حر';
      case IncomeType.investment:
        return 'استثمار';
      case IncomeType.bonus:
        return 'مكافأة';
      case IncomeType.gift:
        return 'هدية';
      case IncomeType.other:
        return 'أخرى';
    }
  }

  String get icon {
    switch (this) {
      case IncomeType.salary:
        return '💼';
      case IncomeType.freelance:
        return '💻';
      case IncomeType.investment:
        return '📈';
      case IncomeType.bonus:
        return '🎁';
      case IncomeType.gift:
        return '🎀';
      case IncomeType.other:
        return '💰';
    }
  }
}

/// Domain entity for an income source.
class IncomeSourceEntity {
  final int id;
  final String name;
  final double amount;
  final IncomeType type;
  final String? tag;
  final int? dayOfMonth;
  final bool isRecurring;
  final DateTime createdAt;

  const IncomeSourceEntity({
    required this.id,
    required this.name,
    required this.amount,
    required this.type,
    this.tag,
    this.dayOfMonth,
    this.isRecurring = true,
    required this.createdAt,
  });

  IncomeSourceEntity copyWith({
    int? id,
    String? name,
    double? amount,
    IncomeType? type,
    String? tag,
    int? dayOfMonth,
    bool? isRecurring,
    DateTime? createdAt,
  }) {
    return IncomeSourceEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      tag: tag ?? this.tag,
      dayOfMonth: dayOfMonth ?? this.dayOfMonth,
      isRecurring: isRecurring ?? this.isRecurring,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
