import 'package:bypayed/features/supplies/domain/entities/supply_entity.dart';

enum SuppliesStatus { initial, loading, loaded, error }

class SuppliesState {
  final List<SupplyEntity> supplies;
  final double totalAutoDeductCost;
  final SuppliesStatus status;
  final String? errorMessage;

  const SuppliesState({
    this.supplies = const [],
    this.totalAutoDeductCost = 0.0,
    this.status = SuppliesStatus.initial,
    this.errorMessage,
  });

  SuppliesState copyWith({
    List<SupplyEntity>? supplies,
    double? totalAutoDeductCost,
    SuppliesStatus? status,
    String? errorMessage,
  }) {
    return SuppliesState(
      supplies: supplies ?? this.supplies,
      totalAutoDeductCost: totalAutoDeductCost ?? this.totalAutoDeductCost,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
