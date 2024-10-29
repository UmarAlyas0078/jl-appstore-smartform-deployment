class FormRulesEntity {
  final int? id;
  final String? name;
  final int? customerId;
  final String? customerName;
  final String? siteName;
  final int? siteId;
  final List<AssetClassName>? assetClasses;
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

class JobTypeEntity {
  final int? id;
  final String? name;
  final String? uniqueId;

  JobTypeEntity({
    required this.id,
    required this.name,
    required this.uniqueId,
  });
}

class TradeEntity {
  final int? id;
  final String? name;
  final String? uniqueId;

  TradeEntity({
    required this.id,
    required this.name,
    required this.uniqueId,
  });
}

class AssetClassName {
  final int? id;
  final String? name;
  final String? uniqueId;

  AssetClassName({
    required this.id,
    required this.name,
    required this.uniqueId,
  });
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