import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/retrofit.dart' as retrofit;
import 'package:smart_form_deployment/data/api/response/base_response.dart';
import 'package:smart_form_deployment/data/api/response/user_detail_response.dart';

import '../response/customer_response.dart';
import '../response/delete_form_rule_response.dart';
import '../response/form_rules_response.dart';

part 'api_client_type.g.dart';

@retrofit.RestApi()
abstract class APIClientType {
  factory APIClientType(Dio dio, {String baseUrl}) = _APIClientType;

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
