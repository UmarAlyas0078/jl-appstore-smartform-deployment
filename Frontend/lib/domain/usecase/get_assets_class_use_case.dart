import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customers_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class GetAssetsClassUseCase implements ParamUseCase<List<CustomerEntity>, GetAssetsClassUseCaseParams> {
  final CustomersRepository repository;

  GetAssetsClassUseCase({required this.repository});

  @override
  Future<List<CustomerEntity>> execute(GetAssetsClassUseCaseParams params) async {
    try {
      final result = await repository.getAssetsClass(params.searchItem);
      return result ?? [];
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class GetAssetsClassUseCaseParams {
  GetAssetsClassUseCaseParams({
    required this.searchItem,
  });

  final String searchItem;
}
