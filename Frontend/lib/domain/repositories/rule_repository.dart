import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/domain/entity/rule_entity.dart';

abstract class RuleRepository {
  Future<RuleEntity> addRule(RuleRequest request);
}
