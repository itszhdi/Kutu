import 'package:kutu_frontend/features/settings/domain/entities/legal_policy.dart';

class PolicyModel extends LegalPolicy {
  PolicyModel({
    required super.id,
    required super.language,
    required super.content,
  });

  factory PolicyModel.fromJson(Map<String, dynamic> json) {
    return PolicyModel(
      id: json['legal_policies_id'],
      language: json['language'],
      content: json['content'],
    );
  }
}
