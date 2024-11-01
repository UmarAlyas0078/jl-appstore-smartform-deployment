import 'package:smart_form_deployment/domain/entity/site_entity.dart';

abstract class SiteRepository {
  Future<List<SiteEntity>> getSiteList(String searchFilter, String customerId);
}
