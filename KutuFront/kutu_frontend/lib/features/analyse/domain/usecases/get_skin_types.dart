import 'package:kutu_frontend/features/analyse/domain/repositories/analyse_repository.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';

class GetSkinTypesUseCase {
  final AnalyseRepository repository;
  GetSkinTypesUseCase(this.repository);

  Future<List<SkinTypeModel>> call(String lang) async {
    return await repository.getSkinTypes(lang);
  }
}