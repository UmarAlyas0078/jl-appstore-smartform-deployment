import 'package:dio/dio.dart';
import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/data/api/response/base_response.dart';
import 'package:smart_form_deployment/data/api/response/rule_response.dart';
import 'package:smart_form_deployment/data/api/response/search_asset_class_response.dart';
import 'package:smart_form_deployment/data/api/response/search_job_types_response.dart';
import 'package:smart_form_deployment/data/api/response/search_trade_response.dart';
import 'package:smart_form_deployment/data/api/response/user_detail_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/retrofit.dart' as retrofit;

import '../response/company_form_response.dart';
import '../request/company_form_request.dart';
import '../response/delete_company_form_response.dart';
import '../response/get_company_form_response.dart';
import '../response/search_customer_response.dart';
import '../response/search_site_response.dart';
import '../response/customer_response.dart';
import '../response/delete_form_rule_response.dart';
import '../response/form_rules_response.dart';

part 'api_client_type.g.dart';

@retrofit.RestApi()
abstract class APIClientType {
  factory APIClientType(Dio dio, {String baseUrl}) = _APIClientType;

  // Add Rule Screen
  @retrofit.GET('/api/Trade')
  Future<BaseListResponse<SearchTradeResponse>> getTrade(
      @retrofit.Query('searchFilter') String searchTerm);

  @retrofit.GET('/api/JobType')
  Future<BaseListResponse<SearchJobTypesResponse>> getJobTypes(
      @retrofit.Query('searchFilter') String searchTerm);

  @retrofit.GET('/api/AssetClass')
  Future<BaseListResponse<SearchAssetClassResponse>> getAssetClass(
      @retrofit.Query('searchFilter') String searchTerm);

  @retrofit.GET('/api/Customer')
  Future<BaseListResponse<SearchCustomerResponse>> getCustomers(
      @retrofit.Query('searchFilter') String searchTerm);

  @retrofit.GET('/api/Site')
  Future<BaseListResponse<SearchSiteResponse>> getSites(
      @retrofit.Query('searchFilter') String customerId);

  @retrofit.GET('/api/Form/GetCompanyForms')
  Future<BasePagingResponse<GetCompanyFormResponse>> getCompanyForms(
      @retrofit.Queries() Map<String, dynamic> queries);

  @retrofit.PUT('/api/form')
  Future<BaseResponse<CompanyFormResponse>> updateCompanyForm(
      @retrofit.Body() CompanyFormRequest request);

  @retrofit.POST('/form')
  Future<BaseResponse<CompanyFormResponse>> addCompanyForm(
      @retrofit.Body() CompanyFormRequest request);

  @retrofit.DELETE('/api/form/{ruleId}/{id}')
  Future<BaseResponse<DeleteCompanyFormResponse>> deleteCompanyForm(
    @retrofit.Path('ruleId') String ruleId,
    @retrofit.Path('id') String id,
  );

  @retrofit.POST('/api/rule')
  Future<BaseResponse<RuleResponse>> addRule(
      @retrofit.Body() RuleRequest request);

  @retrofit.GET('/api/User')
  Future<BaseListResponse<UserDetailResponse>> getUserDetail(
      @retrofit.Query('email') String email);
  @retrofit.GET('/user')
  Future<BaseResponse<UserDetailResponse>> getUserDetail(
    @retrofit.Query('email') String email,
  );

  @retrofit.GET('/api/Customer')
  Future<BaseListResponse<CustomerResponse>> getCustomers(
      @retrofit.Query('searchFilter') String searchFilter);

  @retrofit.GET('/api/Site')
  Future<BaseListResponse<CustomerResponse>> getSites(
      @retrofit.Query('searchFilter') String searchFilter);

  @retrofit.GET('/api/JobType')
  Future<BaseListResponse<CustomerResponse>> getJobType(
      @retrofit.Query('searchFilter') String searchFilter);

  @retrofit.GET('/api/Trade')
  Future<BaseListResponse<CustomerResponse>> getJobTrade(
      @retrofit.Query('searchFilter') String searchFilter);

  @retrofit.GET('/api/AssetClass')
  Future<BaseListResponse<CustomerResponse>> getAssetsClass(
      @retrofit.Query('searchFilter') String searchFilter);

  @retrofit.GET('/api/Rule/SearchRule')
  Future<BasePagingResponse<FormRulesResponse>> getFormRules(
    @retrofit.Query('searchFilter') String searchFilter,
    @retrofit.Query('jobTypeId') String jobTypeId,
    @retrofit.Query('siteId') String siteId,
    @retrofit.Query('customerId') String customerId,
    @retrofit.Query('assetClassId') String assetClassId,
    @retrofit.Query('tradeId') String tradeId,
    @retrofit.Query('pageIndex') String pageIndex,
    @retrofit.Query('pageSize') String pageSize,
  );

  @retrofit.DELETE('/api/Rule/{id}')
  Future<BaseResponse<DeleteFormRuleFlag>> deleteFormRule(
    @retrofit.Path('id') int id,
  );
}
