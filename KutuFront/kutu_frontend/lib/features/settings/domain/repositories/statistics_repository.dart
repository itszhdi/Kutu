import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/settings/domain/entities/user_statistics.dart';

abstract class StatisticsRepository {
  Future<Either<Failure, FullStatistics>> getFullStatistics();
}
