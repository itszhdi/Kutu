import 'package:kutu_frontend/features/analyse/domain/repositories/analyse_repository.dart';

class SaveBirthDateUseCase {
  final AnalyseRepository repository;
  SaveBirthDateUseCase(this.repository);

  Future<void> call(DateTime birthDate) async =>
      await repository.saveBirthDate(birthDate);
}
