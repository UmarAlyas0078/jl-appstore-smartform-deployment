import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class GetJobTradeUseCase implements ParamUseCase<List<CustomerEntity>, GetJobTradeUseCaseParams> {
  final CustomersRepository repository;

  GetJobTradeUseCase({required this.repository});

  @override
  Future<List<CustomerEntity>> execute(GetJobTradeUseCaseParams params) async {
    try {
      final result = await repository.getJobTrade(params.searchItem);
      return result ?? [];
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class GetJobTradeUseCaseParams {
  GetJobTradeUseCaseParams({
    required this.searchItem,
  });

  final String searchItem;
}
