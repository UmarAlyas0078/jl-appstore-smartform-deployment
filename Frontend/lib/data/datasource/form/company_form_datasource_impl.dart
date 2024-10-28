import 'package:dio/dio.dart';
import 'package:smart_form_deployment/data/api/request/company_form_request.dart';
import 'package:smart_form_deployment/data/api/request/delete_company_form_request.dart';
import 'package:smart_form_deployment/data/api/response/company_form_response.dart';
import 'package:smart_form_deployment/data/api/response/delete_company_form_response.dart';
import 'package:smart_form_deployment/data/api/response/get_company_form_response.dart';
import 'package:smart_form_deployment/data/api/response/industry_response.dart';

import '../../api/api_client/api_client_type.dart';
import '../../api/request/get_company_form_request.dart';
import '../../api/response/error_response.dart';
import 'company_form_datasource.dart';

class CompanyFormDatasourceImpl implements CompanyFormDatasource {
  CompanyFormDatasourceImpl({required this.apiClient});

  final APIClientType apiClient;

  @override
  Future<CompanyFormPagingResponse?> getCompanyForms(
      BasePagingRequest request) async {
    try {
      final response = await apiClient.getCompanyForms(
        request.toQueryParameters(),
      );
      return CompanyFormPagingResponse(
          companyForms: response.data, totalForms: response.total);
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<List<IndustryResponse>?> getIndustries(
      BasePagingRequest request) async {
    try {
      final response = await apiClient.getIndustries(
        request.toQueryParameters(),
      );
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<CompanyFormResponse?> updateCompanyForm(
      CompanyFormRequest request) async {
    try {
      final response = await apiClient.updateCompanyForm(request);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<CompanyFormResponse?> addCompanyForm(
      CompanyFormRequest request) async {
    try {
      final response = await apiClient.addCompanyForm(request);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }

  @override
  Future<DeleteCompanyFormResponse?> deleteCompanyForm(
      DeleteCompanyFormRequest request) async {
    try {
      final response =
          await apiClient.deleteCompanyForm(request.ruleId, request.id);
      return response.data;
    } on DioException catch (error) {
      throw BaseErrorResponse.handleErrorResponse(error);
    }
  }
}
