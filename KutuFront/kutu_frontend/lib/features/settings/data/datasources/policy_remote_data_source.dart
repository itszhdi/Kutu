import '../models/policy_model.dart';
import '../../../../core/network/api_client.dart';

abstract class IPolicyRemoteDataSource {
  Future<PolicyModel> getPolicy(String lang);
}

class PolicyRemoteDataSourceImpl implements IPolicyRemoteDataSource {
  final ApiClient _apiClient;

  PolicyRemoteDataSourceImpl(this._apiClient);

  @override
  Future<PolicyModel> getPolicy(String lang) async {
    try {
      final response = await _apiClient.get(
        '/app/policy-by-lang',
        queryParameters: {'lang': lang},
      );

      return PolicyModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
