import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/settings/domain/entities/user_statistics.dart';
import 'package:kutu_frontend/features/settings/domain/repositories/statistics_repository.dart';

class GetStatisticsUseCase {
  final StatisticsRepository repository;

  const GetStatisticsUseCase(this.repository);

  Future<Either<Failure, FullStatistics>> call() {
    return repository.getFullStatistics();
  }
}
