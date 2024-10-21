import 'package:smart_form_deployment/data/api/request/company_form_request.dart';
import 'package:smart_form_deployment/data/api/response/company_form_response.dart';

abstract class CompanyFormDatasource {
  Future<List<CompanyFormResponse>?> getCompanyForms(CompanyFormRequest request);
}