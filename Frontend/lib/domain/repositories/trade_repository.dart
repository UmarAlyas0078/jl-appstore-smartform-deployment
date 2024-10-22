import 'package:smart_form_deployment/domain/entity/trade_entity.dart';

abstract class TradeRepository {
  Future<List<TradeEntity>> getTradeList(String searchFilter);
}
