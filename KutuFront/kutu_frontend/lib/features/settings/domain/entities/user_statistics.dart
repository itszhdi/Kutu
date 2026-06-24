class DailyCompletionStat {
  final DateTime date;
  final int completedCount;
  final int totalCount;
  final double completionRate;

  const DailyCompletionStat({
    required this.date,
    required this.completedCount,
    required this.totalCount,
    required this.completionRate,
  });
}

class MonthlyActivityStat {
  final String month;
  final String? monthLabel;
  final int scanCount;
  final double avgCompletionRate;

  const MonthlyActivityStat({
    required this.month,
    this.monthLabel,
    required this.scanCount,
    required this.avgCompletionRate,
  });
}

class CategoryUsageStat {
  final String categoryName;
  final int count;
  final double percentage;

  const CategoryUsageStat({
    required this.categoryName,
    required this.count,
    required this.percentage,
  });
}

class ProgressPoint {
  final String date;
  final int mark;

  const ProgressPoint({required this.date, required this.mark});
}

class OverviewStats {
  final int totalScans;
  final int currentMonthScans;
  final double avgCompletionRate;
  final int currentStreak;
  final int bestStreak;
  final int totalCareItems;

  const OverviewStats({
    required this.totalScans,
    required this.currentMonthScans,
    required this.avgCompletionRate,
    required this.currentStreak,
    required this.bestStreak,
    required this.totalCareItems,
  });
}

class FullStatistics {
  final OverviewStats overview;
  final List<DailyCompletionStat> dailyCompletion;
  final List<MonthlyActivityStat> monthlyActivity;
  final List<CategoryUsageStat> categoryDistribution;
  final List<ProgressPoint> progressTrend;

  const FullStatistics({
    required this.overview,
    required this.dailyCompletion,
    required this.monthlyActivity,
    required this.categoryDistribution,
    required this.progressTrend,
  });
}
