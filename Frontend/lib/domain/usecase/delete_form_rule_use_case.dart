import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import '../entity/delete_form_rule_entity.dart';
import '../entity/error_entity.dart';
import 'base_usecase.dart';

class DeleteFormRuleUseCase implements ParamUseCase<DeleteFormRuleEntity, DeleteFormRuleUseCaseParams> {
  final CustomersRepository repository;

  DeleteFormRuleUseCase({required this.repository});

  @override
  Future<DeleteFormRuleEntity> execute(DeleteFormRuleUseCaseParams params) async {
    try {
      final result = await repository.deleteFormRule(params.id);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class DeleteFormRuleUseCaseParams {
  DeleteFormRuleUseCaseParams({
    required this.id,
  });

  final int id;
}
