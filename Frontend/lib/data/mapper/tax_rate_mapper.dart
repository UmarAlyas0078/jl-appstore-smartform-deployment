import 'package:direct_sale/data/api/response/search_tax_rate_response.dart';
import 'package:direct_sale/domain/entity/tax_rate_entity.dart';

class TaxRateMapper {
  static TaxRateEntity fromSearchTacRateResponse({
    required SearchTaxRateResponse response,
  }) {
    return TaxRateEntity(
        id: response.id,
        code: response.code,
        value: response.value,
        description: response.description,
        isDefault: response.isDefault);
  }
}
