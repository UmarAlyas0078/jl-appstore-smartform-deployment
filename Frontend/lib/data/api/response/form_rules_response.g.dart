// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'form_rules_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FormRulesResponse _$FormRulesResponseFromJson(Map<String, dynamic> json) =>
    FormRulesResponse(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      customerId: (json['CustomerId'] as num?)?.toInt(),
      customerName: json['CustomerName'] as String?,
      siteName: json['SiteName'] as String?,
      siteId: (json['SiteId'] as num?)?.toInt(),
      assetClasses: (json['AssetClasses'] as List<dynamic>?)
          ?.map((e) => AssetClass.fromJson(e as Map<String, dynamic>))
          .toList(),
      jobTypes: (json['JobTypes'] as List<dynamic>?)
          ?.map((e) => JobType.fromJson(e as Map<String, dynamic>))
          .toList(),
      trades: (json['Trades'] as List<dynamic>?)
          ?.map((e) => Trade.fromJson(e as Map<String, dynamic>))
          .toList(),
      forms: (json['Forms'] as List<dynamic>?)
          ?.map((e) => Form.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FormRulesResponseToJson(FormRulesResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'CustomerId': instance.customerId,
      'CustomerName': instance.customerName,
      'SiteName': instance.siteName,
      'SiteId': instance.siteId,
      'AssetClasses': instance.assetClasses?.map((e) => e.toJson()).toList(),
      'JobTypes': instance.jobTypes?.map((e) => e.toJson()).toList(),
      'Trades': instance.trades?.map((e) => e.toJson()).toList(),
      'Forms': instance.forms?.map((e) => e.toJson()).toList(),
    };

JobType _$JobTypeFromJson(Map<String, dynamic> json) => JobType(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
    );

Map<String, dynamic> _$JobTypeToJson(JobType instance) => <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
    };

Trade _$TradeFromJson(Map<String, dynamic> json) => Trade(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
    );

Map<String, dynamic> _$TradeToJson(Trade instance) => <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
    };

AssetClass _$AssetClassFromJson(Map<String, dynamic> json) => AssetClass(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
    );

Map<String, dynamic> _$AssetClassToJson(AssetClass instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
    };

Form _$FormFromJson(Map<String, dynamic> json) => Form(
      id: (json['Id'] as num?)?.toInt(),
      formId: (json['FormId'] as num?)?.toInt(),
      name: json['Name'] as String?,
      isRequiredOnVisit: json['IsRequiredOnVisit'] as bool?,
      isRequiredOnAsset: json['IsRequiredOnAsset'] as bool?,
      isAsset: json['IsAsset'] as bool?,
      isVisit: json['IsVisit'] as bool?,
      showOns: (json['ShowOns'] as List<dynamic>?)
          ?.map((e) => ShowOn.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FormToJson(Form instance) => <String, dynamic>{
      'Id': instance.id,
      'FormId': instance.formId,
      'Name': instance.name,
      'IsRequiredOnVisit': instance.isRequiredOnVisit,
      'IsRequiredOnAsset': instance.isRequiredOnAsset,
      'IsAsset': instance.isAsset,
      'IsVisit': instance.isVisit,
      'ShowOns': instance.showOns?.map((e) => e.toJson()).toList(),
    };

ShowOn _$ShowOnFromJson(Map<String, dynamic> json) => ShowOn(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
    );

Map<String, dynamic> _$ShowOnToJson(ShowOn instance) => <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
    };
