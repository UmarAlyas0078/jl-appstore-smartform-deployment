import 'package:dio/dio.dart';
import 'package:direct_sale/data/api/response/search_tax_rate_response.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/response/error_response.dart';
import 'tax_rate_datasource.dart';

class TaxRateDataSourceImpl implements TaxRateDataSource {
  final APIClientType apiClient;

  TaxRateDataSourceImpl({required this.apiClient});

  @override
  Future<List<SearchTaxRateResponse>?> getTaxRates() async {
    try {
      final response = await apiClient.getTaxRates();
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
