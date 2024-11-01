import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';

abstract class RuleRepository {
  Future<FormRulesEntity> addRule(RuleRequest request);
}
