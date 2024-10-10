import '../entity/site_entity.dart';

abstract class SiteRepository {
  Future<List<SiteEntity?>> getSites(String customerId, String searchFilter);
}
