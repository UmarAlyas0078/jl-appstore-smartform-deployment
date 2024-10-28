// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RuleResponse _$RuleResponseFromJson(Map<String, dynamic> json) => RuleResponse(
      id: (json['Id'] as num?)?.toInt(),
      uniqueId: json['UniqueId'] as String?,
      name: json['Name'] as String?,
      tenantId: json['TenantId'] as String?,
      customerId: (json['CustomerId'] as num?)?.toInt(),
      siteId: (json['SiteId'] as num?)?.toInt(),
      listForms: (json['Forms'] as List<dynamic>?)
          ?.map((e) => CompanyFormRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      listAssetClass: (json['AssetClassIds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      jobTypeIds: (json['JobTypeIds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      tradeIds: (json['TradeGuids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isDeleted: json['IsDeleted'] as bool?,
      createdAt: json['CreatedAt'] as String?,
      updatedAt: json['UpdatedAt'] as String?,
      rowVersion: json['RowVersion'] as String?,
    );

Map<String, dynamic> _$RuleResponseToJson(RuleResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'UniqueId': instance.uniqueId,
      'TenantId': instance.tenantId,
      'Name': instance.name,
      'CustomerId': instance.customerId,
      'SiteId': instance.siteId,
      'Forms': instance.listForms,
      'AssetClassIds': instance.listAssetClass,
      'JobTypeIds': instance.jobTypeIds,
      'TradeGuids': instance.tradeIds,
      'IsDeleted': instance.isDeleted,
      'UpdatedAt': instance.updatedAt,
      'CreatedAt': instance.createdAt,
      'RowVersion': instance.rowVersion,
    };
