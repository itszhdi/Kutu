import 'dart:io';
import 'package:kutu_frontend/features/account/domain/entities/user.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/skin_analysis_result.dart';

abstract class AccountRepository {
  Future<UserEntity> getUserInfo();

  Future<UserEntity> updatePersonalInfo({
    required int userId,
    String? username,
    DateTime? birthDate,
    String? sex,
  });
  Future<UserEntity> updateEmail({
    required int userId,
    required String newEmail,
  });

  Future<void> updatePassword({
    required int userId,
    required String oldPassword,
    required String newPassword,
  });

  Future<void> deleteAccount();
  Future<PhotoUploadResponse> uploadUserPhoto(File file);
}
