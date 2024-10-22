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
  Future<List<CustomerEntity>> getCustomerList(String searchFilter) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await ruleDatasource.getCustomers(searchFilter);
        if (response != null) {
          return response
              .map((response) => CustomerEntity(
                  id: response.id,
                  customerId: response.stringId,
                  customerName: response.name,
                  address1: response.address1,
                  address2: response.address2,
                  address3: response.address3,
                  address4: response.address4,
                  postCode: response.postCode,
                  contact: response.contact,
                  emailAddress: response.emailAddress,
                  telephone: response.telephone,
                  accountManagerId: response.accountManagerId,
                  accountManagerName: response.accountManagerName,
                  jobOrderNumberMandatory: response.isOrderNumberMandatory,
                  fcLibraryId: response.fcLibraryId,
                  impactJobPriority: response.impactJobPriority))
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
