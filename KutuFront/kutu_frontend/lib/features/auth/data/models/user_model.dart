class UserModel {
  final int userId;
  final String email;
  final String username;
  final String? sex;
  final int? age;
  final bool active;
  final bool verified;

  UserModel({
    required this.userId,
    required this.email,
    required this.username,
    this.sex,
    this.age,
    required this.active,
    required this.verified,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    userId: json['user_id'],
    email: json['email'],
    username: json['username'],
    sex: json['sex'],
    age: json['age'],
    active: json['active'],
    verified: json['verified'],
  );
}
