import 'package:smart_form_deployment/data/api/request/company_form_request.dart';
import 'package:smart_form_deployment/data/api/request/get_company_form_request.dart';
import 'package:smart_form_deployment/data/api/response/company_form_response.dart';
import 'package:smart_form_deployment/data/api/response/delete_company_form_response.dart';
import 'package:smart_form_deployment/data/api/response/get_company_form_response.dart';
import 'package:smart_form_deployment/data/api/response/industry_response.dart';

import '../../api/request/delete_company_form_request.dart';

abstract class CompanyFormDatasource {
  Future<CompanyFormPagingResponse?> getCompanyForms(
      BasePagingRequest request);

  Future<List<IndustryResponse>?> getIndustries(
      BasePagingRequest request);

  Future<CompanyFormResponse?> addCompanyForm(CompanyFormRequest request);

  Future<CompanyFormResponse?> updateCompanyForm(CompanyFormRequest request);

  Future<DeleteCompanyFormResponse?> deleteCompanyForm(
    DeleteCompanyFormRequest request,
  );
}
