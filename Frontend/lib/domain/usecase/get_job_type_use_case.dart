import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class GetJobTypeUseCase implements ParamUseCase<List<CustomerEntity>, GetJobTypeUseCaseParams> {
  final CustomersRepository repository;

  GetJobTypeUseCase({required this.repository});

  @override
  Future<List<CustomerEntity>> execute(GetJobTypeUseCaseParams params) async {
    try {
      final result = await repository.getJobType(params.searchItem);
      return result ?? [];
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class GetJobTypeUseCaseParams {
  GetJobTypeUseCaseParams({
    required this.searchItem,
  });

  final String searchItem;
}
