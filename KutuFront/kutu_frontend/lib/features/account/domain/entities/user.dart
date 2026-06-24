import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final int userId;
  final String username;
  final String email;
  final bool active;
  final bool verified;
  final int? age;
  final String? sex;
  final String? userPhoto;
  final int? overallScore;

  const UserEntity({
    required this.userId,
    required this.username,
    required this.email,
    required this.active,
    required this.verified,
    this.age,
    this.sex,
    this.userPhoto,
    this.overallScore,
  });

  UserEntity copyWith({
    int? userId,
    String? username,
    String? email,
    bool? active,
    bool? verified,
    int? age,
    String? sex,
    String? userPhoto,
    int? overallScore,
  }) {
    return UserEntity(
      userId: userId ?? this.userId,
      username: username ?? this.username,
      email: email ?? this.email,
      active: active ?? this.active,
      verified: verified ?? this.verified,
      age: age ?? this.age,
      sex: sex ?? this.sex,
      userPhoto: userPhoto ?? this.userPhoto,
      overallScore: overallScore ?? this.overallScore,
    );
  }

  @override
  List<Object?> get props => [
    userId,
    username,
    email,
    active,
    verified,
    age,
    sex,
    userPhoto,
    overallScore,
  ];
}
