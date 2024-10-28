import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/data/datasource/rule/rule_datasource.dart';
import 'package:smart_form_deployment/domain/entity/rule_entity.dart';
import 'package:smart_form_deployment/domain/repositories/rule_repository.dart';

import '../../app/utils/app_connectivity.dart';
import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../mapper/exception_mapper.dart';

class RuleRepositoryImpl implements RuleRepository {
  RuleRepositoryImpl({required this.datasource});

  final RuleDatasource datasource;

  @override
  Future<RuleEntity> addRule(RuleRequest request) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await datasource.addRule(request);
        if (response == null) {
          throw BaseErrorEntity.noData();
        } else {
          return RuleEntity(
            id: response.id,
            name: response.name,
            customerId: response.customerId,
            siteId: response.siteId,
          );
        }
      } on BaseErrorResponse catch (error) {
        throw ExceptionMapper.toBaseErrorEntity(error);
      }
    } else {
      throw BaseErrorEntity.noNetworkError();
    }
  }
}
