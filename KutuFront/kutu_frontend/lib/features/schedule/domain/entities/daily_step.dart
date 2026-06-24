import 'package:equatable/equatable.dart';

class DailyStep extends Equatable {
  final String id;
  final String title;
  final int stepTypeId;
  final String stepName;
  final String imageUrl;
  final bool isCompleted;
  final bool isMorning;
  final bool isWeekly;

  const DailyStep({
    required this.id,
    required this.title,
    required this.stepTypeId,
    required this.stepName,
    required this.imageUrl,
    required this.isMorning,
    this.isWeekly = false,
    this.isCompleted = false,
  });

  DailyStep copyWith({
    String? id,
    String? title,
    int? stepTypeId,
    String? stepName,
    String? imageUrl,
    bool? isCompleted,
    bool? isWeekly,
    bool? isMorning,
  }) {
    return DailyStep(
      id: id ?? this.id,
      title: title ?? this.title,
      stepTypeId: stepTypeId ?? this.stepTypeId,
      stepName: stepName ?? this.stepName,
      imageUrl: imageUrl ?? this.imageUrl,
      isCompleted: isCompleted ?? this.isCompleted,
      isMorning: isMorning ?? this.isMorning,
      isWeekly: isWeekly ?? this.isWeekly,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    stepTypeId,
    stepName,
    imageUrl,
    isCompleted,
    isMorning,
    isWeekly,
  ];
}
