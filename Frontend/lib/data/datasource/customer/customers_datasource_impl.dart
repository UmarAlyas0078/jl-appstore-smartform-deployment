import 'package:dio/dio.dart';
import 'package:smart_form_deployment/data/api/response/base_response.dart';
import 'package:smart_form_deployment/data/api/response/form_rules_response.dart';
import 'package:smart_form_deployment/data/api/response/search_customer_response.dart';
import 'package:smart_form_deployment/data/datasource/customer/customers_datasource.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/request/find_all_form_rules_request.dart';
import '../../api/response/delete_form_rule_response.dart';
import '../../api/response/error_response.dart';

class CustomersDatasourceImpl implements CustomersDatasource {
  final APIClientType apiClientIgnoreToken;

  CustomersDatasourceImpl({required this.apiClientIgnoreToken});

  @override
  Future<List<SearchCustomerResponse>?> getCustomers(
      String searchFilter, String siteId) async {
    try {
      final response =
          await apiClientIgnoreToken.getCustomers(searchFilter, siteId);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchCustomerResponse>?> getJobType(String searchFilter) async {
    try {
      final response = await apiClientIgnoreToken.getJobType(searchFilter);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchCustomerResponse>?> getJobTrade(String searchFilter) async {
    try {
      final response = await apiClientIgnoreToken.getJobTrade(searchFilter);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchCustomerResponse>?> getAssetsClass(
      String searchFilter) async {
    try {
      final response = await apiClientIgnoreToken.getAssetsClass(searchFilter);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<BasePagingResponse<FormRulesResponse>> getFormRules(
      FindAllFormRulesRequest request) async {
    try {
      var queryParameters = request.toQueryParameters();
      final response = await apiClientIgnoreToken.getFormRules(
        queryParameters['searchFilter'],
        queryParameters['jobTypeId'],
        queryParameters['siteId'],
        queryParameters['customerId'],
        queryParameters['assetClassId'],
        queryParameters['tradeId'],
        queryParameters['pageIndex'],
        queryParameters['pageSize'],
      );
      return response;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<DeleteFormRuleFlag?> deleteFormRule(int id) async {
    try {
      final response = await apiClientIgnoreToken.deleteFormRule(id);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchCustomerResponse>?> getSites(
      String searchFilter, String customerId) async {
    try {
      final response =
          await apiClientIgnoreToken.getSites(searchFilter, customerId);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
