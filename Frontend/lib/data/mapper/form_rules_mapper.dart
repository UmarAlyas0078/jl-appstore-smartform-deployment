import 'package:smart_form_deployment/data/api/response/delete_form_rule_response.dart';
import 'package:smart_form_deployment/data/api/response/form_rules_response.dart';
import 'package:smart_form_deployment/domain/entity/asset_class_entity.dart';
import 'package:smart_form_deployment/domain/entity/delete_form_rule_entity.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';

import '../../domain/entity/company_form_entity.dart';
import '../../domain/entity/job_type_entity.dart';
import '../../domain/entity/trade_entity.dart';

class FormRulesMapper {
  static FormRulesEntity fromResponseToEntity(FormRulesResponse response) {
    return FormRulesEntity(
      id: response.id,
      name: response.name,
      customerId: response.customerId,
      customerName: response.customerName,
      siteName: response.siteName,
      siteId: response.siteId,
      assetClasses: response.assetClasses?.map((jobType) => AssetClassEntity(
        id: jobType.id,
        name: jobType.name,
        uniqueId: jobType.uniqueId,
      )).toList(),
      trades: response.trades?.map((jobType) => TradeEntity(
        id: jobType.id,
        name: jobType.name,
        uniqueId: jobType.uniqueId,
      )).toList(),
      jobTypes: response.jobTypes?.map((jobType) => JobTypeEntity(
        id: jobType.id,
        name: jobType.name,
        uniqueId: jobType.uniqueId,
      )).toList(),
      forms: response.forms?.map((form) => FormEntity(
        id: form.id,
        formId: form.formId,
        name: form.name,
        isRequiredOnVisit: form.isRequiredOnVisit,
        isRequiredOnAsset: form.isRequiredOnAsset,
        isAsset: form.isAsset,
        isVisit: form.isVisit,
        showOns: form.showOns?.map((showOn) => ShowOnEntity(
          id: showOn.id ?? 0,
          name: showOn.name,
        )).toList(),
      )).toList(),
    );
  }

  static DeleteFormRuleEntity fromDeleteFormRuleResponseToEntity(DeleteFormRuleFlag response) {
    return DeleteFormRuleEntity(
     isDeleted: response.isDeleted,
     errorMessage: response.isDeleted ? '' : 'Cannot find rule to delete',
    );
  }
}
