import 'package:direct_sale/domain/entity/tax_rate_entity.dart';

abstract class TaxRateRepository {
  Future<List<TaxRateEntity?>> getTaxRates();
}
