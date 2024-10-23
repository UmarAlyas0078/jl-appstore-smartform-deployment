import 'package:smart_form_deployment/data/api/request/find_all_form_rules_request.dart';
import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import '../entity/error_entity.dart';
import '../entity/form_rules_entity.dart';
import 'base_usecase.dart';

class GetFormRulesUseCase implements ParamUseCase<AllFormRulesEntityPagingEntity, GetFormRulesUseCaseParams> {

  final CustomersRepository repository;
  GetFormRulesUseCase({required this.repository});

  @override
  Future<AllFormRulesEntityPagingEntity> execute(GetFormRulesUseCaseParams params) async {
    try {
      final result = await repository.getFormRules(params.request);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class GetFormRulesUseCaseParams {
  GetFormRulesUseCaseParams({
    required this.request,
  });

  final FindAllFormRulesRequest request;
}
