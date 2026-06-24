class DailyCompletionStatModel {
  final DateTime date;
  final int completedCount;
  final int totalCount;
  final double completionRate;

  const DailyCompletionStatModel({
    required this.date,
    required this.completedCount,
    required this.totalCount,
    required this.completionRate,
  });

  factory DailyCompletionStatModel.fromJson(Map<String, dynamic> json) {
    return DailyCompletionStatModel(
      date: DateTime.parse(json['date'] as String),
      completedCount: json['completed_count'] as int,
      totalCount: json['total_count'] as int,
      completionRate: (json['completion_rate'] as num).toDouble(),
    );
  }
}

class MonthlyActivityStatModel {
  final String month;
  final String? monthLabel;
  final int scanCount;
  final double avgCompletionRate;

  const MonthlyActivityStatModel({
    required this.month,
    this.monthLabel,
    required this.scanCount,
    required this.avgCompletionRate,
  });

  factory MonthlyActivityStatModel.fromJson(Map<String, dynamic> json) {
    return MonthlyActivityStatModel(
      month: json['month'] as String,
      monthLabel: json['month_label'] as String?,
      scanCount: json['scan_count'] as int,
      avgCompletionRate: (json['avg_completion_rate'] as num).toDouble(),
    );
  }
}

class CategoryUsageStatModel {
  final String categoryName;
  final int count;
  final double percentage;

  const CategoryUsageStatModel({
    required this.categoryName,
    required this.count,
    required this.percentage,
  });

  factory CategoryUsageStatModel.fromJson(Map<String, dynamic> json) {
    return CategoryUsageStatModel(
      categoryName: json['category_name'] as String,
      count: json['count'] as int,
      percentage: (json['percentage'] as num).toDouble(),
    );
  }
}

class ProgressPointModel {
  final String date;
  final int mark;

  const ProgressPointModel({required this.date, required this.mark});

  factory ProgressPointModel.fromJson(Map<String, dynamic> json) {
    return ProgressPointModel(
      date: json['date'] as String,
      mark: json['mark'] as int,
    );
  }
}

class OverviewStatsModel {
  final int totalScans;
  final int currentMonthScans;
  final double avgCompletionRate;
  final int currentStreak;
  final int bestStreak;
  final int totalCareItems;

  const OverviewStatsModel({
    required this.totalScans,
    required this.currentMonthScans,
    required this.avgCompletionRate,
    required this.currentStreak,
    required this.bestStreak,
    required this.totalCareItems,
  });

  factory OverviewStatsModel.fromJson(Map<String, dynamic> json) {
    return OverviewStatsModel(
      totalScans: json['total_scans'] as int,
      currentMonthScans: json['current_month_scans'] as int,
      avgCompletionRate: (json['avg_completion_rate'] as num).toDouble(),
      currentStreak: json['current_streak'] as int,
      bestStreak: json['best_streak'] as int,
      totalCareItems: json['total_care_items'] as int,
    );
  }
}

class FullStatisticsModel {
  final OverviewStatsModel overview;
  final List<DailyCompletionStatModel> dailyCompletion;
  final List<MonthlyActivityStatModel> monthlyActivity;
  final List<CategoryUsageStatModel> categoryDistribution;
  final List<ProgressPointModel> progressTrend;

  const FullStatisticsModel({
    required this.overview,
    required this.dailyCompletion,
    required this.monthlyActivity,
    required this.categoryDistribution,
    required this.progressTrend,
  });

  factory FullStatisticsModel.fromJson(Map<String, dynamic> json) {
    return FullStatisticsModel(
      overview: OverviewStatsModel.fromJson(
        json['overview'] as Map<String, dynamic>,
      ),
      dailyCompletion: (json['daily_completion'] as List)
          .map(
            (e) => DailyCompletionStatModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      monthlyActivity: (json['monthly_activity'] as List)
          .map(
            (e) => MonthlyActivityStatModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      categoryDistribution: (json['category_distribution'] as List)
          .map(
            (e) => CategoryUsageStatModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      progressTrend: (json['progress_trend'] as List)
          .map((e) => ProgressPointModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
