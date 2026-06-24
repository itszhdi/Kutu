import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_save_request.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';

class SaveCareRoutineUseCase {
  final CareRepository repository;
  SaveCareRoutineUseCase(this.repository);

  Future<Either<Failure, void>> call(Map<int, Set<String>> selectedProducts) {
    // Конвертируем Map из UI в список для бэкенда
    final List<CareSaveRequestItem> items = [];
    selectedProducts.forEach((step, productIds) {
      for (var id in productIds) {
        items.add(CareSaveRequestItem(step: step, cosmeticId: int.parse(id)));
      }
    });

    return repository.saveCareRoutine(items);
  }
}
