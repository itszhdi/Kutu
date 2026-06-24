import 'package:kutu_frontend/features/account/domain/entities/user.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.userId,
    required super.username,
    required super.email,
    required super.active,
    required super.verified,
    super.age,
    super.sex,
    super.userPhoto,
    super.overallScore,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['user_id'] as int,
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      active: json['active'] as bool? ?? false,
      verified: json['verified'] as bool? ?? false,
      age: json['age'] as int?,
      sex: json['sex'] as String?,
      userPhoto: json['user_photo'] as String?,
      overallScore: json['overall_score'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'username': username,
      'email': email,
      'active': active,
      'verified': verified,
      'age': age,
      'sex': sex,
      'user_photo': userPhoto,
      'overall_score': overallScore,
    };
  }
}
