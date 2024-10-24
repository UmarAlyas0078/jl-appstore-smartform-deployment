import 'package:smart_form_deployment/data/api/response/get_company_form_response.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';

class CompanyFormMapper {
  static CompanyFormPagingEntity toCompanyFormPagingEntity(
      CompanyFormPagingResponse response) {
    return CompanyFormPagingEntity(
        companyFormEntities: response.companyForms != null
            ? response.companyForms!.map((e) => toCompanyFormEntity(e)).toList()
            : [],
        totalForms: response.totalForms ?? 0);
  }

  static CompanyFormEntity toCompanyFormEntity(
      GetCompanyFormResponse response) {
    return CompanyFormEntity(
      formId: response.formId,
      uniqueId: response.uniqueId,
      name: response.name,
      industry: response.industry,
      type: response.type,
      reviewUrl: response.reviewUrl,
      isAsset: response.isVisit,
      isVisit: response.isVisit,
    );
  }
}
