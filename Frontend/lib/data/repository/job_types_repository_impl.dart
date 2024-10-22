import 'package:smart_form_deployment/domain/entity/job_type_entity.dart';
import 'package:smart_form_deployment/domain/repositories/job_types_repository.dart';

import '../../app/utils/app_connectivity.dart';
import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../datasource/rule/rule_datasource.dart';
import '../mapper/exception_mapper.dart';

class JobTypesRepositoryImpl extends JobTypesRepository {
  final RuleDatasource ruleDatasource;

  JobTypesRepositoryImpl({required this.ruleDatasource});

  @override
  Future<List<JobTypeEntity>> getJobTypesList(String searchFilter) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await ruleDatasource.getAssetClasses(searchFilter);
        if (response != null) {
          return response
              .map((response) => JobTypeEntity(
                    id: response.id,
                    name: response.name,
                    uniqueId: response.uniqueId,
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
