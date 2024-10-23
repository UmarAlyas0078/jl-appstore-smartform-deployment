import 'package:smart_form_deployment/data/api/response/form_rules_response.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';

class FormRulesMapper {
  static FormRulesEntity fromResponseToEntity(FormRulesResponse response) {
    return FormRulesEntity(
      id: response.id,
      name: response.name,
      customerId: response.customerId,
      customerName: response.customerName,
      siteName: response.siteName,
      siteId: response.siteId,
      assetClassId: response.assetClassId,
      assetClassName: response.assetClassName,
      jobTypes: response.jobTypes.map((jobType) => JobTypeEntity(
        id: jobType.id,
        name: jobType.name,
        uniqueId: jobType.uniqueId,
      )).toList(),
      forms: response.forms.map((form) => FormEntity(
        id: form.id,
        formId: form.formId,
        name: form.name,
        isRequiredOnVisit: form.isRequiredOnVisit,
        isRequiredOnAsset: form.isRequiredOnAsset,
        isAsset: form.isAsset,
        isVisit: form.isVisit,
        showOns: form.showOns.map((showOn) => ShowOnEntity(
          id: showOn.id,
          name: showOn.name,
        )).toList(),
      )).toList(),
    );
  }

}
