import 'package:equatable/equatable.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';

class CareItemEntity extends Equatable {
  final int careId;
  final int step;
  final DateTime startUsage;
  final String period;
  final Product cosmetic;

  const CareItemEntity({
    required this.careId,
    required this.step,
    required this.startUsage,
    required this.period,
    required this.cosmetic,
  });

  @override
  List<Object?> get props => [careId, step, startUsage, period, cosmetic];
}
