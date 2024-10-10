import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/entity/customer_type_entity.dart';
import 'package:direct_sale/domain/repositories/customer_repository.dart';
import 'package:direct_sale/domain/usecase/base_usecase.dart';

import '../entity/error_entity.dart';

class AccountManagerUseCase with ConfigModule implements NoParamUseCase<List<CustomerTypeEntity>?> {
  AccountManagerUseCase({required this.customerRepository});

  final CustomerRepository customerRepository;

  @override
  Future<List<CustomerTypeEntity>?> execute() async {
    try {
      final result = await customerRepository.getAccountManagers();
      return result ?? [];
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
