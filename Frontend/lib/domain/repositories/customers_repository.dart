import 'package:smart_form_deployment/domain/entity/customer_entity.dart';

import '../../data/api/request/find_all_form_rules_request.dart';
import '../entity/delete_form_rule_entity.dart';
import '../entity/form_rules_entity.dart';

abstract class CustomersRepository {

  Future<List<CustomerEntity>?> getCustomers(String searchFilter, String siteId);

  Future<List<CustomerEntity>?> getSites(String searchFilter, String customerId);

  Future<List<CustomerEntity>?> getJobType(String searchFilter);

  Future<List<CustomerEntity>?> getJobTrade(String searchFilter);

  Future<List<CustomerEntity>?> getAssetsClass(String searchFilter);

  Future<AllFormRulesEntityPagingEntity> getFormRules(FindAllFormRulesRequest request);

  Future<DeleteFormRuleEntity> deleteFormRule(int id);
}
