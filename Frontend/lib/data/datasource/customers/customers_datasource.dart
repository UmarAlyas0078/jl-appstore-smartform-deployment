import 'package:direct_sale/data/api/response/create_site_response.dart';
import 'package:direct_sale/data/api/response/customer_tags_response.dart';

import '../../api/request/create_site_request.dart';
import '../../api/response/create_customer_response.dart';
import '../../api/response/customer_type_response.dart';
import '../../api/response/search_customer_response.dart';

abstract class CustomersDatasource {
  Future<List<SearchCustomerResponse>?> fetchCustomers(String searchTerm);

  Future<List<CustomerTypeResponse>?> getCustomerTypes();

  Future<List<CustomerTypeResponse>?> getSellingRates();

  Future<List<CustomerTypeResponse>?> getAccountManagers();

  Future<List<CustomerTypeResponse>?> getAreas();

  Future<List<CustomerTagsResponse>?> getCustomerTags();

  Future<List<CustomerTagsResponse>?> getSiteTags();

  Future<CreateSiteResponse?> createSite(CreateSiteRequest createSiteRequest);

  Future<CreateCustomerResponse?> createCustomer(CreateSiteRequest createSiteRequest);
}
