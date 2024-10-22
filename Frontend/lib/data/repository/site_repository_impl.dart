import 'package:smart_form_deployment/domain/entity/site_entity.dart';
import 'package:smart_form_deployment/domain/repositories/site_repository.dart';

import '../../app/utils/app_connectivity.dart';
import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../datasource/rule/rule_datasource.dart';
import '../mapper/exception_mapper.dart';

class SiteRepositoryImpl extends SiteRepository {
  final RuleDatasource ruleDatasource;

  SiteRepositoryImpl({required this.ruleDatasource});

  @override
  Future<List<SiteEntity>> getSiteList(String searchFilter) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await ruleDatasource.getSites(searchFilter);
        if (response != null) {
          return response
              .map((response) => SiteEntity(
                    id: response.id,
                    name: response.name,
                    contact: response.contact,
                    telephone: response.telephone,
                    customerAutoId: response.customerAutoId,
                    customerId: response.customerId,
                    customerStringId: response.customerStringId,
                    customer: response.customer,
                    emailAddress: response.emailAddress,
                    impactJobPriority: response.impactJobPriority,
                    fcLibraryId: response.fcLibraryId,
                    priorityId: response.priorityId,
                    priorityStringId: response.priorityStringId,
                    priorityDescription: response.priorityDescription,
                    customerPriorityId: response.customerPriorityId,
                    accountManagerId: response.accountManagerId,
                    accountManagerName: response.accountManagerName,
                    customerPriorityStringId: response.customerPriorityStringId,
                    customerPriorityDescription:
                        response.customerPriorityDescription,
                    address1: response.address1,
                    address2: response.address2,
                    address3: response.address3,
                    address4: response.address4,
                    postCode: response.postCode,
                    description: response.description,
                    jobOrderNumberMandatory: response.jobOrderNumberMandatory,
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
