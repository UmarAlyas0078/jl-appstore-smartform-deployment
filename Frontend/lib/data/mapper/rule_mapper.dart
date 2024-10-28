import 'package:smart_form_deployment/data/api/response/rule_response.dart';
import 'package:smart_form_deployment/domain/entity/rule_entity.dart';

class RuleMapper {
  static RuleEntity toRuleEntity(RuleResponse ruleResponse) {
    return RuleEntity(
      id: ruleResponse.id,
      name: ruleResponse.name,
      customerId: ruleResponse.customerId,
      siteId: ruleResponse.siteId,
    );
  }
}
