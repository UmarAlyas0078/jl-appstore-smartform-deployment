import 'package:dio/dio.dart';
import 'package:direct_sale/data/api/response/search_site_response.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/response/error_response.dart';
import 'site_datasource.dart';

class SiteDataSourceImpl implements SiteDataSource {
  final APIClientType apiClient;

  SiteDataSourceImpl({required this.apiClient});

  @override
  Future<List<SearchSiteResponse>?> getSites(String customerId, String searchFilter) async {
    try {
      final response = await apiClient.getSites(customerId, searchFilter);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
