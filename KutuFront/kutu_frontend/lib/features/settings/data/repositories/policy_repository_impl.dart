import '../../domain/entities/legal_policy.dart';
import '../../domain/repositories/policy_repository.dart';
import '../datasources/policy_remote_data_source.dart';

class PolicyRepositoryImpl implements IPolicyRepository {
  final IPolicyRemoteDataSource remoteDataSource;

  PolicyRepositoryImpl(this.remoteDataSource);

  @override
  Future<LegalPolicy> getPolicyByLang(String lang) async {
    return await remoteDataSource.getPolicy(lang);
  }
}
