import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class GetSitesUseCase
    implements ParamUseCase<List<CustomerEntity>, GetSitesUseCaseParams> {
  final CustomersRepository repository;

  GetSitesUseCase({required this.repository});

  @override
  Future<List<CustomerEntity>> execute(GetSitesUseCaseParams params) async {
    try {
      final result =
          await repository.getSites(params.searchItem, params.customerId);
      return result ?? [];
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class GetSitesUseCaseParams {
  GetSitesUseCaseParams({
    required this.customerId,
    required this.searchItem,
  });

  final String searchItem;
  final String customerId;
}
