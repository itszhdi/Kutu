import 'package:kutu_frontend/features/analyse/data/datasources/analyse_remote_datasource.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/analyse_history_item.dart';
import 'package:kutu_frontend/features/analyse/domain/repositories/analyse_repository.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';

class AnalyseRepositoryImpl implements AnalyseRepository {
  final AnalyseRemoteDataSource remoteDataSource;
  AnalyseRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> saveBirthDate(DateTime birthDate) async =>
      await remoteDataSource.saveBirthDate(birthDate);

  @override
  Future<void> saveSex(String sex) async => await remoteDataSource.saveSex(sex);

  @override
  Future<void> saveSkinType(List<String>? skinTypes) async =>
      await remoteDataSource.saveSkinType(skinTypes);

  @override
  Future<void> saveSkinDetails(String? allergies, String? comment) async =>
      await remoteDataSource.saveSkinDetails(allergies, comment);

  @override
  Future<List<SkinTypeModel>> getSkinTypes(String lang) async =>
      await remoteDataSource.getSkinTypes(lang);

  @override
  Future<List<AnalyseHistoryItem>> getAnalyseHistory() async =>
      await remoteDataSource.getAnalyseHistory();

  @override
  Future<void> submitSkinRating(int rating) async =>
      await remoteDataSource.submitSkinRating(rating);
}
