import 'package:dio/dio.dart';
import 'package:smart_form_deployment/data/api/response/base_response.dart';
import 'package:smart_form_deployment/data/api/response/user_detail_response.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/retrofit.dart' as retrofit;

import '../response/company_form_response.dart';
import '../request/company_form_request.dart';
import '../response/get_company_form_response.dart';

part 'api_client_type.g.dart';

@retrofit.RestApi()
abstract class APIClientType {
  factory APIClientType(Dio dio, {String baseUrl}) = _APIClientType;

  @retrofit.GET('/Form/GetCompanyForms')
  Future<BasePagingResponse<GetCompanyFormResponse>> getCompanyForms(
    @retrofit.Queries() Map<String, dynamic> queries,
  );

  @retrofit.PUT('/form')
  Future<BaseResponse<CompanyFormResponse>> updateCompanyForm(
    @retrofit.Body() CompanyFormRequest request,
  );

  @retrofit.GET('/user')
  Future<BaseResponse<UserDetailResponse>> getUserDetail(
      @retrofit.Query('email') String email);
}
