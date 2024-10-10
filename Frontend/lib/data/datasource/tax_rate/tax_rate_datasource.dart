import 'package:direct_sale/data/api/response/search_tax_rate_response.dart';

abstract class TaxRateDataSource {
  Future<List<SearchTaxRateResponse>?> getTaxRates();
}
