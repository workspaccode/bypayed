class PriorityScore {
  final int goalId;
  final String goalName;
  final double score;           // 0.0 - 100.0
  final int? estimatedMonths;   // الوقت المتوقع
  final double suggestedBoost;  // المبلغ المقترح لزيادته

  const PriorityScore({
    required this.goalId,
    required this.goalName,
    required this.score,
    this.estimatedMonths,
    required this.suggestedBoost,
  });

  // حساب الـ Score بناءً على عدة عوامل
  static double calculate({
    required int priority,          // 1-5
    required double progressPct,    // 0.0-1.0
    required DateTime? deadline,
    required double remainingAmount,
  }) {
    double score = 0.0;

    // الأولوية اليدوية (40%)
    // priority ranges 1 (highest) to 5 (lowest)
    score += (6 - priority) * 8.0;

    // قرب الـ deadline (30%)
    if (deadline != null) {
      final daysLeft = deadline.difference(DateTime.now()).inDays;
      if (daysLeft < 30) {
        score += 30.0;
      } else if (daysLeft < 90) {
        score += 20.0;
      } else if (daysLeft < 180) {
        score += 10.0;
      }
    }

    // نسبة الاكتمال - الأقرب للإنجاز يأخذ boost (30%)
    if (progressPct > 0.8) {
      score += 30.0;
    } else if (progressPct > 0.5) {
      score += 15.0;
    }

    return score.clamp(0.0, 100.0);
  }
}
