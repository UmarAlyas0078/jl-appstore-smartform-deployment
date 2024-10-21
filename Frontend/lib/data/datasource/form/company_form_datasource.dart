import 'package:smart_form_deployment/data/api/request/company_form_request.dart';
import 'package:smart_form_deployment/data/api/request/get_company_form_request.dart';
import 'package:smart_form_deployment/data/api/response/company_form_response.dart';
import 'package:smart_form_deployment/data/api/response/get_company_form_response.dart';

abstract class CompanyFormDatasource {
  Future<List<GetCompanyFormResponse>?> getCompanyForms(GetCompanyFormRequest request);
  Future<CompanyFormResponse?> updateCompanyForm(CompanyFormRequest request);
}