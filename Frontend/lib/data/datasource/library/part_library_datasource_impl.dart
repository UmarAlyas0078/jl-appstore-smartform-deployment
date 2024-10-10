import 'package:dio/dio.dart';
import 'package:direct_sale/data/api/response/seach_part_library_response.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/response/error_response.dart';
import 'part_library_datasource.dart';

class PartLibraryDataSourceImpl implements PartLibraryDataSource {
  final APIClientType apiClient;

  PartLibraryDataSourceImpl({required this.apiClient});

  @override
  Future<List<SearchPartLibraryResponse>?> getPartsLibrary() async {
    try {
      final response = await apiClient.getPartsLibrary();
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
