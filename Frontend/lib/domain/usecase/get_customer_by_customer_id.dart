import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customer_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class GetCustomerByCustomerIdUseCase
    implements ParamUseCase<CustomerEntity, String> {
  final CustomerRepository repository;

  GetCustomerByCustomerIdUseCase({required this.repository});

  @override
  Future<CustomerEntity> execute(String params) async {
    try {
      final result = await repository.getCustomerById(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
