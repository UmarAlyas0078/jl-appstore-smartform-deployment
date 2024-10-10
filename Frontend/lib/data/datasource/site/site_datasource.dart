import 'package:direct_sale/data/api/response/search_site_response.dart';

abstract class SiteDataSource {
  Future<List<SearchSiteResponse>?> getSites(String customerId, String searchFilter);
}
