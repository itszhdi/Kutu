import 'package:equatable/equatable.dart';

class DailyLogModel extends Equatable {
  final int careId;
  final String period;
  final bool isCompleted;

  const DailyLogModel({
    required this.careId,
    required this.period,
    required this.isCompleted,
  });

  factory DailyLogModel.fromJson(Map<String, dynamic> json) {
    return DailyLogModel(
      careId: json['care_id'],
      period: json['period'],
      isCompleted: json['is_completed'],
    );
  }

  @override
  List<Object?> get props => [careId, period, isCompleted];
}
