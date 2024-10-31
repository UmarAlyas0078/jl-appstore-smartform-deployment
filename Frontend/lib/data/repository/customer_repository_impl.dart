import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/repositories/customer_repository.dart';

import '../../app/utils/app_connectivity.dart';
import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../datasource/rule/rule_datasource.dart';
import '../mapper/exception_mapper.dart';

class CustomerRepositoryImpl extends CustomerRepository {
  final RuleDatasource ruleDatasource;

  CustomerRepositoryImpl({required this.ruleDatasource});

  @override
  Future<List<CustomerEntity>> getCustomerList(
      String searchFilter, String siteId) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response =
            await ruleDatasource.getCustomers(searchFilter, siteId);
        if (response != null) {
          return response
              .map((response) => CustomerEntity(
                    id: response.id ?? 0,
                    name: response.name ?? '',
                    uniqueId: response.uniqueId ?? '',
                  ))
              .toList();
        } else {
          throw BaseErrorEntity.noData();
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }
}
