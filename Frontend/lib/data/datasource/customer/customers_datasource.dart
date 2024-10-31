import 'package:smart_form_deployment/data/api/response/form_rules_response.dart';

import '../../api/request/find_all_form_rules_request.dart';
import '../../api/response/base_response.dart';
import '../../api/response/delete_form_rule_response.dart';
import '../../api/response/search_customer_response.dart';

abstract class CustomersDatasource {
  Future<List<SearchCustomerResponse>?> getCustomers(String searchFilter, String siteId);

  Future<List<SearchCustomerResponse>?> getSites(String searchFilter, String customerId);

  Future<List<SearchCustomerResponse>?> getJobType(String searchFilter);

  Future<List<SearchCustomerResponse>?> getJobTrade(String searchFilter);

  Future<List<SearchCustomerResponse>?> getAssetsClass(String searchFilter);

  Future<BasePagingResponse<FormRulesResponse>> getFormRules(
      FindAllFormRulesRequest searchFilter);

  Future<DeleteFormRuleFlag?> deleteFormRule(int id);
}
