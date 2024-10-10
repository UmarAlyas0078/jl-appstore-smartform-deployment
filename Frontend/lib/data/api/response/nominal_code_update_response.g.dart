// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nominal_code_update_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NominalCodeUpdateResponse _$NominalCodeUpdateResponseFromJson(
        Map<String, dynamic> json) =>
    NominalCodeUpdateResponse(
      uniqueId: json['uniqueId'] as String?,
      autoId: (json['autoId'] as num?)?.toInt(),
      tenantId: json['tenantId'] as String?,
      userId: (json['userId'] as num?)?.toInt(),
      description: json['description'] as String?,
      qty: (json['qty'] as num?)?.toInt(),
      costPerUnit: (json['costPerUnit'] as num?)?.toDouble(),
      sellPerUnit: (json['sellPerUnit'] as num?)?.toDouble(),
      discountAmount: (json['discountAmount'] as num?)?.toDouble(),
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble(),
      vatRate: (json['vatRate'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toDouble(),
      invoiceGuid: json['invoiceGuid'] as String?,
      nominalCodeId: json['nominalCodeId'] as String?,
      nominalCode: json['nominalCode'] as String?,
      nominalCodeDescription: json['nominalCodeDescription'] as String?,
      taxCodeId: json['taxCodeId'] as String?,
      taxCodeDescription: json['taxCodeDescription'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      deleted: json['deleted'] as bool?,
      version: InvoiceUpdateVersionResponse.fromJson(
          json['version'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NominalCodeUpdateResponseToJson(
        NominalCodeUpdateResponse instance) =>
    <String, dynamic>{
      'uniqueId': instance.uniqueId,
      'autoId': instance.autoId,
      'tenantId': instance.tenantId,
      'userId': instance.userId,
      'description': instance.description,
      'qty': instance.qty,
      'costPerUnit': instance.costPerUnit,
      'sellPerUnit': instance.sellPerUnit,
      'discountAmount': instance.discountAmount,
      'discountPercentage': instance.discountPercentage,
      'vatRate': instance.vatRate,
      'total': instance.total,
      'invoiceGuid': instance.invoiceGuid,
      'nominalCodeId': instance.nominalCodeId,
      'nominalCode': instance.nominalCode,
      'nominalCodeDescription': instance.nominalCodeDescription,
      'taxCodeId': instance.taxCodeId,
      'taxCodeDescription': instance.taxCodeDescription,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'deleted': instance.deleted,
      'version': instance.version,
    };
