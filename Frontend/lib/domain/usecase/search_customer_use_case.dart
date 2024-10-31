import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customer_repository.dart';

import '../entity/error_entity.dart';
import 'base_usecase.dart';

class SearchCustomerUseCase
    extends ParamUseCase<List<CustomerEntity>, GetCustomerParams> {
  final CustomerRepository customerRepository;

  SearchCustomerUseCase({required this.customerRepository});

  @override
  Future<List<CustomerEntity>> execute(GetCustomerParams params) async {
    try {
      final result = await customerRepository.getCustomerList(
          params.searchFilter, params.siteId);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}

class GetCustomerParams {
  final String searchFilter;
  final String siteId;

  GetCustomerParams({
    required this.searchFilter,
    required this.siteId,
  });
}
