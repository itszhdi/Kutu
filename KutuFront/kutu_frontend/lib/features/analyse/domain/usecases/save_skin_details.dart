import 'package:kutu_frontend/features/analyse/domain/repositories/analyse_repository.dart';

class SaveSkinDetailsUseCase {
  final AnalyseRepository repository;
  SaveSkinDetailsUseCase(this.repository);

  Future<void> call(String? allergies, String? comment) async {
    return await repository.saveSkinDetails(allergies, comment);
  }
}
