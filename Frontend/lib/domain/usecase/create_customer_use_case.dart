import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/entity/create_site_entity.dart';
import 'package:direct_sale/domain/repositories/customer_repository.dart';
import 'package:direct_sale/domain/usecase/base_usecase.dart';

import '../entity/create_customer_response_entity.dart';
import '../entity/error_entity.dart';

class CreateCustomerUseCase with ConfigModule implements ParamUseCase<CreateCustomerResponseEntity, CreateCustomerUseCaseParams> {
  CreateCustomerUseCase({required this.customerRepository});

  final CustomerRepository customerRepository;

  @override
  Future<CreateCustomerResponseEntity> execute(CreateCustomerUseCaseParams params) async {
    try {
      final result = await customerRepository.createCustomer(params.entity);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class CreateCustomerUseCaseParams {
  CreateCustomerUseCaseParams({
    required this.entity,
  });

  final CreateSiteEntity entity;
}
