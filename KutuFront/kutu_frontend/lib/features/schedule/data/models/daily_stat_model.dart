import 'package:equatable/equatable.dart';

class DailyStatModel extends Equatable {
  final String date;
  final int completedCount;

  const DailyStatModel({
    required this.date,
    required this.completedCount,
  });

  factory DailyStatModel.fromJson(Map<String, dynamic> json) {
    return DailyStatModel(
      date: json['date'],
      completedCount: json['completed_count'],
    );
  }

  @override
  List<Object?> get props => [date, completedCount];
}
