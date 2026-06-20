import 'package:bypayed/features/salary_ritual/domain/entities/distribution_result.dart';

enum SalaryRitualStatus { initial, loading, calculated, success, error }

class SalaryRitualState {
  final DistributionResult? distribution;
  final SalaryRitualStatus status;
  final String? errorMessage;
  final double extraSavingsBoost;

  const SalaryRitualState({
    this.distribution,
    this.status = SalaryRitualStatus.initial,
    this.errorMessage,
    this.extraSavingsBoost = 0.0,
  });

  SalaryRitualState copyWith({
    DistributionResult? distribution,
    SalaryRitualStatus? status,
    String? errorMessage,
    double? extraSavingsBoost,
  }) {
    return SalaryRitualState(
      distribution: distribution ?? this.distribution,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      extraSavingsBoost: extraSavingsBoost ?? this.extraSavingsBoost,
    );
  }
}
