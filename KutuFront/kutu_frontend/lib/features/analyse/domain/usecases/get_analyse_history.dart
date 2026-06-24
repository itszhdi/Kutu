import 'package:kutu_frontend/features/analyse/domain/entities/analyse_history_item.dart';
import 'package:kutu_frontend/features/analyse/domain/repositories/analyse_repository.dart';

class GetAnalyseHistoryUseCase {
  final AnalyseRepository repository;
  GetAnalyseHistoryUseCase(this.repository);

  Future<List<AnalyseHistoryItem>> call() async {
    return await repository.getAnalyseHistory();
  }
}
