import 'package:smart_form_deployment/domain/entity/trade_entity.dart';
import 'package:smart_form_deployment/domain/repositories/trade_repository.dart';
import 'package:smart_form_deployment/domain/usecase/base_usecase.dart';

import '../entity/error_entity.dart';

class SearchTradeUseCase extends ParamUseCase<List<TradeEntity>, String> {
  final TradeRepository tradeRepository;

  SearchTradeUseCase({required this.tradeRepository});

  @override
  Future<List<TradeEntity>> execute(String params) async {
    try {
      final result = await tradeRepository.getTradeList(params);
      return result;
    } on BaseErrorEntity catch (error) {
      throw error.message ?? '';
    }
  }
}
