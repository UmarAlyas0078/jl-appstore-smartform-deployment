import 'package:dio/dio.dart';
import 'package:direct_sale/data/api/response/system_setting_response.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/response/error_response.dart';
import 'system_settings_datasource.dart';

class SystemSettingsDataSourceImpl implements SystemSettingsDataSource {
  final APIClientType apiClient;

  SystemSettingsDataSourceImpl({required this.apiClient});

  @override
  Future<List<SystemSettingsResponse>?> fetchSystemSettings() async {
    try {
      final response = await apiClient.getSites('', '');
      return (response.data as List)
          .map((json) => SystemSettingsResponse.fromJson(json))
          .toList();
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
