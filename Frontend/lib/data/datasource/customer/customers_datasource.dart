import 'package:smart_form_deployment/data/api/response/customer_response.dart';
import 'package:smart_form_deployment/data/api/response/form_rules_response.dart';

import '../../api/request/find_all_form_rules_request.dart';
import '../../api/response/base_response.dart';
import '../../api/response/delete_form_rule_response.dart';

abstract class CustomersDatasource {

  Future<List<CustomerResponse>?> getCustomers(String searchFilter);

  Future<List<CustomerResponse>?> getSites(String searchFilter);

  Future<List<CustomerResponse>?> getJobType(String searchFilter);

  Future<List<CustomerResponse>?> getJobTrade(String searchFilter);

  Future<List<CustomerResponse>?> getAssetsClass(String searchFilter);

  Future<BasePagingResponse<FormRulesResponse>> getFormRules(FindAllFormRulesRequest searchFilter);

  Future<DeleteFormRuleFlag?> deleteFormRule(int id);
}
