import 'package:smart_form_deployment/domain/entity/asset_class_entity.dart';
import 'package:smart_form_deployment/domain/entity/job_type_entity.dart';
import 'package:smart_form_deployment/domain/entity/trade_entity.dart';

class FormRulesEntity {
  final int? id;
  final String? name;
  final int? customerId;
  final String? customerName;
  final String? siteName;
  final int? siteId;
  final List<AssetClassEntity>? assetClasses;
  final List<TradeEntity>? trades;
  final List<JobTypeEntity>? jobTypes;
  final List<FormEntity>? forms;

  FormRulesEntity({
    required this.id,
    required this.name,
    required this.customerId,
    required this.customerName,
    required this.siteName,
    required this.siteId,
    required this.assetClasses,
    required this.trades,
    required this.jobTypes,
    required this.forms,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
    'RuleName': name,
    'Forms': customerName,
    'Customer': customerName,
    'Site': siteName,
    'JobType': jobTypes == null || jobTypes!.isEmpty ? '-' : jobTypes![0].name,
    'Trade': trades == null || trades!.isEmpty ? '-' : trades![0].name,
    'Assets': assetClasses == null || assetClasses!.isEmpty ? '-' : assetClasses![0].name,
  };
}

class FormEntity {
  final int? id;
  final int? formId;
  final String? name;
  final bool? isRequiredOnVisit;
  final bool? isRequiredOnAsset;
  final bool? isAsset;
  final bool? isVisit;
  final List<ShowOnEntity>? showOns;

  FormEntity({
    required this.id,
    required this.formId,
    required this.name,
    required this.isRequiredOnVisit,
    required this.isRequiredOnAsset,
    required this.isAsset,
    required this.isVisit,
    required this.showOns,
  });
}

class ShowOnEntity {
  final int? id;
  final String? name;

  ShowOnEntity({
    required this.id,
    required this.name,
  });
}


class AllFormRulesEntityPagingEntity {
  final List<FormRulesEntity>? formRulesEntity;
  final int? totalItems;

  AllFormRulesEntityPagingEntity({
    required this.formRulesEntity,
    required this.totalItems,
  });
}