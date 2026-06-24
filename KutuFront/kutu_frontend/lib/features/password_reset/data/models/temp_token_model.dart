import 'package:kutu_frontend/features/password_reset/domain/entities/temp_token_entity.dart';

class TempTokenModel extends TempTokenEntity {
  const TempTokenModel({required super.token});

  factory TempTokenModel.fromJson(Map<String, dynamic> json) {
    return TempTokenModel(token: json['temp_token'] as String);
  }

  // Метод для конвертации Data Model в Domain Entity
  TempTokenEntity toEntity() {
    return TempTokenEntity(token: token);
  }
}
