import 'package:kutu_frontend/features/analyse/domain/entities/analyse_history_item.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';

abstract class AnalyseRepository {
  Future<void> saveBirthDate(DateTime birthDate);
  Future<void> saveSex(String sex);
  Future<void> saveSkinType(List<String>? skinTypes);
  Future<void> saveSkinDetails(String? allergies, String? comment);
  Future<List<SkinTypeModel>> getSkinTypes(String lang);
  Future<List<AnalyseHistoryItem>> getAnalyseHistory();
  Future<void> submitSkinRating(int rating);
}
