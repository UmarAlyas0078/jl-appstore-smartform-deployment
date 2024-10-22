import 'package:smart_form_deployment/data/datasource/rule/rule_datasource.dart';
import 'package:smart_form_deployment/domain/entity/asset_class_entity.dart';
import 'package:smart_form_deployment/domain/repositories/asset_class_repository.dart';

import '../../app/utils/app_connectivity.dart';
import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../mapper/exception_mapper.dart';

class AssetClassRepositoryImpl extends AssetClassRepository {
  final RuleDatasource ruleDatasource;

  AssetClassRepositoryImpl({required this.ruleDatasource});

  @override
  Future<List<AssetClassEntity>> getJobTypesList(String searchFilter) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await ruleDatasource.getAssetClasses(searchFilter);
        if (response != null) {
          return response
              .map((response) => AssetClassEntity(
                  id: response.id,
                  name: response.name,
                  uniqueId: response.uniqueId))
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
