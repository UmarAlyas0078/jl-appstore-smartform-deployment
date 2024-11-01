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
  Future<List<SiteEntity>> getSiteList(
    String searchFilter,
    String customerId,
  ) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response =
            await ruleDatasource.getListSites(searchFilter, customerId);
        if (response != null) {
          return response
              .map((response) => SiteEntity(
                    id: response.id,
                    name: response.name,
                    uniqueId: response.uniqueId,
                    customerId: response.customerId,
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
