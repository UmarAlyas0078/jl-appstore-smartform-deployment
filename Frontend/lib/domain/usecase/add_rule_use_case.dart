import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';
import 'package:smart_form_deployment/domain/repositories/rule_repository.dart';
import 'package:smart_form_deployment/domain/usecase/base_usecase.dart';

import '../entity/error_entity.dart';

class AddRuleUseCase implements ParamUseCase<FormRulesEntity, RuleRequest> {
  final RuleRepository repository;

  AddRuleUseCase({required this.repository});

  @override
  Future<FormRulesEntity> execute(RuleRequest params) async {
    try {
      final result = await repository.addRule(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
