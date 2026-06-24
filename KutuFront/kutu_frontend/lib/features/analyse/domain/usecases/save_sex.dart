import 'package:kutu_frontend/features/analyse/domain/repositories/analyse_repository.dart';

class SaveSexUseCase {
  final AnalyseRepository repository;
  SaveSexUseCase(this.repository);

  Future<void> call(String sex) async => await repository.saveSex(sex);
}