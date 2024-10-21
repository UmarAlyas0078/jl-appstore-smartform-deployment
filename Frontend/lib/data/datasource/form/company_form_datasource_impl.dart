import 'package:dio/dio.dart';
import 'package:smart_form_deployment/data/api/response/company_form_response.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/request/company_form_request.dart';
import '../../api/response/error_response.dart';
import 'company_form_datasource.dart';

class CompanyFormDatasourceImpl implements CompanyFormDatasource {
  CompanyFormDatasourceImpl({required this.apiClient});

  final APIClientType apiClient;

  @override
  Future<List<CompanyFormResponse>?> getCompanyForms(
      CompanyFormRequest request) async {
    try {
      final response = await apiClient.getCompanyForms(
        request.toQueryParameters(),
      );
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
