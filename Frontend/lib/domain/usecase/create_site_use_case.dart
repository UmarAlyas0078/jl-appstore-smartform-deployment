import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/entity/create_site_entity.dart';
import 'package:direct_sale/domain/repositories/customer_repository.dart';
import 'package:direct_sale/domain/usecase/base_usecase.dart';

import '../entity/create_site_response_entity.dart';
import '../entity/error_entity.dart';

class CreateSiteUseCase with ConfigModule implements ParamUseCase<CreateSiteResponseEntity, CreateSiteUseCaseParams> {
  CreateSiteUseCase({required this.customerRepository});

  final CustomerRepository customerRepository;

  @override
  Future<CreateSiteResponseEntity> execute(CreateSiteUseCaseParams params) async {
    try {
      final result = await customerRepository.createSite(params.entity);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class CreateSiteUseCaseParams {
  CreateSiteUseCaseParams({
    required this.entity,
  });

  final CreateSiteEntity entity;
}
