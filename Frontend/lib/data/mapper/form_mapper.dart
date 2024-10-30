import 'package:smart_form_deployment/data/api/response/form_rules_response.dart';
import 'package:smart_form_deployment/data/api/response/get_company_form_response.dart';
import 'package:smart_form_deployment/data/api/response/industry_response.dart';
import 'package:smart_form_deployment/domain/entity/company_form_entity.dart';
import 'package:smart_form_deployment/domain/entity/industry_entity.dart';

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

  static ShowOnEntity toShowOnEntity(ShowOn response) {
    return ShowOnEntity(
      id: response.id ?? 0,
      name: response.name,
    );
  }

  static IndustryEntity toIndustryEntity(IndustryResponse response) {
    return IndustryEntity(
      id: response.id,
      name: response.name,
      uniqueId: response.uniqueId,
    );
  }

  static List<ShowOnEntity> showOnEntities = [
    ShowOnEntity(id: 0, name: 'Accept'),
    ShowOnEntity(id: 1, name: 'Travel'),
    ShowOnEntity(id: 2, name: 'Arrive'),
    ShowOnEntity(id: 3, name: 'Complete'),
    ShowOnEntity(id: 4, name: 'Abandon Travel'),
    ShowOnEntity(id: 5, name: 'Leave Site'),
    ShowOnEntity(id: 6, name: 'Reject'),
    ShowOnEntity(id: 7, name: 'Abort'),
    ShowOnEntity(id: 8, name: 'No Access'),
  ];
}
