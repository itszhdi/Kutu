import '../entities/legal_policy.dart';

abstract class IPolicyRepository {
  Future<LegalPolicy> getPolicyByLang(String lang);
}
