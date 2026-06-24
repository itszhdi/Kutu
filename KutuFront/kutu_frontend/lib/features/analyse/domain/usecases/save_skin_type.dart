import 'package:kutu_frontend/features/analyse/domain/repositories/analyse_repository.dart';

class SaveSkinTypeUseCase {
  final AnalyseRepository repository;
  SaveSkinTypeUseCase(this.repository);

  Future<void> call(List<String>? skinTypes) async {
    return await repository.saveSkinType(skinTypes);
  }
}
