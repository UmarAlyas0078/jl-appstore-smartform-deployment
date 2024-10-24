import 'package:smart_form_deployment/data/api/response/company_form_response.dart';
import 'package:smart_form_deployment/data/api/response/get_company_form_response.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';

class CompanyFormMapper {
  static CompanyFormPagingEntity toCompanyFormPagingEntity(
      GetCompanyFormResponse response) {
    return CompanyFormPagingEntity(companyFormEntities: [], totalForms: 100);
  }
}
