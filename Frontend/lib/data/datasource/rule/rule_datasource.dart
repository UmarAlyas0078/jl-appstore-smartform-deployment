import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/data/api/response/rule_response.dart';
import 'package:smart_form_deployment/data/api/response/search_asset_class_response.dart';
import 'package:smart_form_deployment/data/api/response/search_customer_response.dart';
import 'package:smart_form_deployment/data/api/response/search_job_types_response.dart';
import 'package:smart_form_deployment/data/api/response/search_site_response.dart';
import 'package:smart_form_deployment/data/api/response/search_trade_response.dart';

abstract class RuleDatasource {
  Future<RuleResponse?> addRule(RuleRequest request);

  Future<List<SearchCustomerResponse>?> getCustomers(String searchFilter);

  Future<List<SearchCustomerResponse>?> getSites(
      String searchFilter, String customerId);

  Future<List<SearchSiteResponse>?> getListSites(
    String searchFilter,
    String customerId,
  );

  Future<List<SearchAssetClassResponse>?> getAssetClasses(String searchFilter);

  Future<List<SearchTradeResponse>?> getTrades(String searchFilter);

  Future<List<SearchJobTypesResponse>?> getJobTypes(String searchFilter);

  Future<SearchCustomerResponse>? getCustomerById(String customerId);
}
