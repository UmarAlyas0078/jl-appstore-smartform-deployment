import 'package:dio/dio.dart';
import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/data/api/response/rule_response.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/response/error_response.dart';
import 'rule_datasource.dart';

class RuleDatasourceImpl implements RuleDatasource {
  RuleDatasourceImpl({required this.apiClient});

  final APIClientType apiClient;

  @override
  Future<RuleResponse?> addRule(RuleRequest request) async {
    try {
      final response = await apiClient.addRule(request);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
