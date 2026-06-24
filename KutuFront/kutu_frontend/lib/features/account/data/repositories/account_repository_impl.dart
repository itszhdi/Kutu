import 'dart:io';
import 'package:kutu_frontend/features/account/data/datasources/account_remote_datasource.dart';
import 'package:kutu_frontend/features/account/domain/entities/user.dart';
import 'package:kutu_frontend/features/account/domain/repositories/account_repository.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/skin_analysis_result.dart';

class AccountRepositoryImpl implements AccountRepository {
  final AccountRemoteDataSource _remoteDataSource;

  AccountRepositoryImpl(this._remoteDataSource);

  @override
  Future<UserEntity> getUserInfo() async {
    final model = await _remoteDataSource.getUserInfo();
    return model;
  }

  @override
  Future<UserEntity> updatePersonalInfo({
    required int userId,
    String? username,
    DateTime? birthDate,
    String? sex,
  }) async {
    String? dateStr;

    if (birthDate != null) {
      dateStr =
          "${birthDate.year}-${birthDate.month.toString().padLeft(2, '0')}-${birthDate.day.toString().padLeft(2, '0')}";
    }

    final data = {'username': username, 'birth_date': dateStr, 'sex': sex};

    final model = await _remoteDataSource.updatePersonalInfo(userId, data);
    return model;
  }

  @override
  Future<UserEntity> updateEmail({
    required int userId,
    required String newEmail,
  }) async {
    final model = await _remoteDataSource.updateEmail(userId, newEmail);
    return model;
  }

  @override
  Future<void> updatePassword({
    required int userId,
    required String oldPassword,
    required String newPassword,
  }) async {
    await _remoteDataSource.updatePassword(userId, oldPassword, newPassword);
  }

  @override
  Future<void> deleteAccount() async {
    await _remoteDataSource.deleteAccount();
  }

  @override
  Future<PhotoUploadResponse> uploadUserPhoto(File file) async {
    return await _remoteDataSource.uploadUserPhoto(file);
  }
}
