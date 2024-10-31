import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class GetCustomersUseCase
    implements ParamUseCase<List<CustomerEntity>, GetCustomersUseCaseParams> {
  final CustomersRepository repository;

  GetCustomersUseCase({required this.repository});

  @override
  Future<List<CustomerEntity>> execute(GetCustomersUseCaseParams params) async {
    try {
      final result =
          await repository.getCustomers(params.searchItem, params.siteId);
      return result ?? [];
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class GetCustomersUseCaseParams {
  GetCustomersUseCaseParams({
    required this.searchItem,
    required this.siteId,
  });

  final String searchItem;
  final String siteId;
}
