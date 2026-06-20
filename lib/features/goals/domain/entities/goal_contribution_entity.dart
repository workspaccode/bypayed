class GoalContributionEntity {
  final int id;
  final int goalId;
  final double amount;
  final DateTime date;
  final String source; // salary_auto, manual, rollover

  const GoalContributionEntity({
    required this.id,
    required this.goalId,
    required this.amount,
    required this.date,
    required this.source,
  });

  GoalContributionEntity copyWith({
    int? id,
    int? goalId,
    double? amount,
    DateTime? date,
    String? source,
  }) {
    return GoalContributionEntity(
      id: id ?? this.id,
      goalId: goalId ?? this.goalId,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      source: source ?? this.source,
    );
  }
}
