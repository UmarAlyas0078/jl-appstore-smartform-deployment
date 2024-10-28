import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customer_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class SearchCustomerUseCase extends ParamUseCase<List<CustomerEntity>, String> {
  final CustomerRepository customerRepository;

  SearchCustomerUseCase({required this.customerRepository});

  @override
  Future<List<CustomerEntity>> execute(String params) async {
    try {
      final result = await customerRepository.getCustomerList(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
