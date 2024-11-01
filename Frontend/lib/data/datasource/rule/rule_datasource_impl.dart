import 'package:dio/dio.dart';
import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/data/api/response/search_asset_class_response.dart';
import 'package:smart_form_deployment/data/api/response/search_customer_response.dart';
import 'package:smart_form_deployment/data/api/response/search_job_types_response.dart';
import 'package:smart_form_deployment/data/api/response/search_site_response.dart';
import 'package:smart_form_deployment/data/api/response/search_trade_response.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/response/error_response.dart';
import '../../api/response/form_rules_response.dart';
import 'rule_datasource.dart';

class RuleDatasourceImpl implements RuleDatasource {
  RuleDatasourceImpl({required this.apiClient});

  final APIClientType apiClient;

  @override
  Future<FormRulesResponse?> addRule(RuleRequest request) async {
    try {
      late FormRulesResponse? response;
      if (request.isEdit) {
        response = await apiClient.editRule(request.id!, request);
      } else {
        response = await apiClient.addRule(request);
      }
      return response;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchAssetClassResponse>?> getAssetClasses(
      String searchFilter) async {
    try {
      final response = await apiClient.getAssetClass(searchFilter);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchCustomerResponse>?> getCustomers(
      String searchFilter) async {
    try {
      final response = await apiClient.getCustomers(searchFilter);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchCustomerResponse>?> getSites(
      String searchFilter, String customerId) async {
    try {
      final response = await apiClient.getSites(searchFilter, customerId);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchTradeResponse>?> getTrades(String searchFilter) async {
    try {
      final response = await apiClient.getTrade(searchFilter);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchJobTypesResponse>?> getJobTypes(String searchFilter) async {
    try {
      final response = await apiClient.getJobTypes(searchFilter);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<SearchCustomerResponse> getCustomerById(String customerId) async {
    try {
      final response = await apiClient.getCustomersById(customerId);
      return response;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<SearchSiteResponse>?> getListSites(
      String searchFilter, String customerId) async {
    try {
      final response = await apiClient.getListSites(searchFilter, customerId);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
