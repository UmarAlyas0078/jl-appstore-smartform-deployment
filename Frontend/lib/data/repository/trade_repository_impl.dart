import 'package:smart_form_deployment/domain/entity/trade_entity.dart';
import 'package:smart_form_deployment/domain/repositories/trade_repository.dart';

import '../../app/utils/app_connectivity.dart';
import '../../domain/entity/error_entity.dart';
import '../api/response/error_response.dart';
import '../datasource/rule/rule_datasource.dart';
import '../mapper/exception_mapper.dart';

class TradeRepositoryImpl extends TradeRepository {
  final RuleDatasource ruleDatasource;

  TradeRepositoryImpl({required this.ruleDatasource});

  @override
  Future<List<TradeEntity>> getTradeList(String searchFilter) async {
    if (await AppConnectivity.instance.isInternetAvailable()) {
      try {
        final response = await ruleDatasource.getTrades(searchFilter);
        if (response != null) {
          return response
              .map((response) => TradeEntity(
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
