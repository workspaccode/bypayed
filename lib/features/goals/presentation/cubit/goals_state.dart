import 'package:bypayed/features/goals/domain/entities/goal_entity.dart';
import 'package:bypayed/features/goals/domain/entities/priority_score.dart';

enum GoalsStatus { initial, loading, loaded, error }

class GoalsState {
  final List<GoalEntity> goals;
  final List<PriorityScore> priorityScores;
  final double totalAllocated;       // مجموع monthlyAllocation
  final double availableForGoals;    // ما تبقى من الدخل بعد الأقساط والمستلزمات
  final bool isOverAllocated;        // تجاوز الدخل المتاح
  final GoalsStatus status;
  final String? errorMessage;

  const GoalsState({
    this.goals = const [],
    this.priorityScores = const [],
    this.totalAllocated = 0.0,
    this.availableForGoals = 0.0,
    this.isOverAllocated = false,
    this.status = GoalsStatus.initial,
    this.errorMessage,
  });

  GoalsState copyWith({
    List<GoalEntity>? goals,
    List<PriorityScore>? priorityScores,
    double? totalAllocated,
    double? availableForGoals,
    bool? isOverAllocated,
    GoalsStatus? status,
    String? errorMessage,
  }) {
    return GoalsState(
      goals: goals ?? this.goals,
      priorityScores: priorityScores ?? this.priorityScores,
      totalAllocated: totalAllocated ?? this.totalAllocated,
      availableForGoals: availableForGoals ?? this.availableForGoals,
      isOverAllocated: isOverAllocated ?? this.isOverAllocated,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
