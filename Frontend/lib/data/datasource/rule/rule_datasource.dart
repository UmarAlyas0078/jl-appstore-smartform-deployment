import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/data/api/response/rule_response.dart';

abstract class RuleDatasource {
  Future<RuleResponse?> addRule(RuleRequest request);
}
