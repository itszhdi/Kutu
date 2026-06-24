import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/settings/data/datasources/statistics_remote_datasource.dart';
import 'package:kutu_frontend/features/settings/data/models/statistics_model.dart';
import 'package:kutu_frontend/features/settings/domain/entities/user_statistics.dart';
import 'package:kutu_frontend/features/settings/domain/repositories/statistics_repository.dart';

class StatisticsRepositoryImpl implements StatisticsRepository {
  final StatisticsRemoteDataSource remoteDataSource;

  const StatisticsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, FullStatistics>> getFullStatistics() async {
    try {
      final model = await remoteDataSource.getFullStatistics();
      return Right(_mapModelToEntity(model));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  FullStatistics _mapModelToEntity(FullStatisticsModel m) {
    return FullStatistics(
      overview: OverviewStats(
        totalScans: m.overview.totalScans,
        currentMonthScans: m.overview.currentMonthScans,
        avgCompletionRate: m.overview.avgCompletionRate,
        currentStreak: m.overview.currentStreak,
        bestStreak: m.overview.bestStreak,
        totalCareItems: m.overview.totalCareItems,
      ),
      dailyCompletion: m.dailyCompletion
          .map(
            (e) => DailyCompletionStat(
              date: e.date,
              completedCount: e.completedCount,
              totalCount: e.totalCount,
              completionRate: e.completionRate,
            ),
          )
          .toList(),
      monthlyActivity: m.monthlyActivity
          .map(
            (e) => MonthlyActivityStat(
              month: e.month,
              monthLabel: e.monthLabel,
              scanCount: e.scanCount,
              avgCompletionRate: e.avgCompletionRate,
            ),
          )
          .toList(),

      categoryDistribution: m.categoryDistribution
          .map(
            (e) => CategoryUsageStat(
              categoryName: e.categoryName,
              count: e.count,
              percentage: e.percentage,
            ),
          )
          .toList(),
      progressTrend: m.progressTrend
          .map((e) => ProgressPoint(date: e.date, mark: e.mark))
          .toList(),
    );
  }
}
