enum GoalType {
  rent,
  travel,
  tech,
  emergency,
  family,
  custom;

  String get arabicName {
    switch (this) {
      case GoalType.rent:
        return 'إيجار';
      case GoalType.travel:
        return 'سفر';
      case GoalType.tech:
        return 'تقنية';
      case GoalType.emergency:
        return 'طوارئ';
      case GoalType.family:
        return 'عائلة';
      case GoalType.custom:
        return 'مخصص';
    }
  }

  String get defaultIcon {
    switch (this) {
      case GoalType.rent:
        return '🏠';
      case GoalType.travel:
        return '✈️';
      case GoalType.tech:
        return '💻';
      case GoalType.emergency:
        return '🚨';
      case GoalType.family:
        return '👨‍👩‍👧‍👦';
      case GoalType.custom:
        return '⭐';
    }
  }
}

enum GoalStatus {
  active,
  completed,
  paused;

  String get arabicName {
    switch (this) {
      case GoalStatus.active:
        return 'نشط';
      case GoalStatus.completed:
        return 'مكتمل';
      case GoalStatus.paused:
        return 'موقوف مؤقتاً';
    }
  }
}

class GoalEntity {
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

  const GoalEntity({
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

  double get progressPercentage {
    if (targetAmount <= 0) return 0.0;
    return (currentAmount / targetAmount).clamp(0.0, 1.0);
  }

  double get remainingAmount => (targetAmount - currentAmount).clamp(0.0, double.infinity);

  int? estimatedMonthsToComplete(double avgMonthlyContribution) {
    if (avgMonthlyContribution <= 0 || remainingAmount <= 0) return null;
    return (remainingAmount / avgMonthlyContribution).ceil();
  }

  GoalEntity copyWith({
    int? id,
    String? name,
    String? icon,
    String? colorHex,
    double? targetAmount,
    double? currentAmount,
    int? priority,
    double? monthlyAllocation,
    DateTime? deadline,
    GoalType? type,
    bool? isAutoDeduct,
    GoalStatus? status,
    DateTime? createdAt,
  }) {
    return GoalEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      priority: priority ?? this.priority,
      monthlyAllocation: monthlyAllocation ?? this.monthlyAllocation,
      deadline: deadline ?? this.deadline,
      type: type ?? this.type,
      isAutoDeduct: isAutoDeduct ?? this.isAutoDeduct,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
