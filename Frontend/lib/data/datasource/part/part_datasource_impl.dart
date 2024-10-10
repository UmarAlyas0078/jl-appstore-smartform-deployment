import 'package:dio/dio.dart';
import 'package:direct_sale/data/api/response/search_part_response.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/response/error_response.dart';
import 'part_datasource.dart';

class PartDataSourceImpl implements PartDataSource {
  final APIClientType apiClient;

  PartDataSourceImpl({required this.apiClient});

  @override
  Future<List<SearchPartResponse>?> getParts(String partLibraryId) async {
    try {
      final response = await apiClient.getParts(partLibraryId);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
