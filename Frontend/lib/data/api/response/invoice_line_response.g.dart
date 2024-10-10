// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_line_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InvoiceLineResponse _$InvoiceLineResponseFromJson(Map<String, dynamic> json) =>
    InvoiceLineResponse(
      invoiceLineId: json['InvoiceLineId'] as String?,
      id: (json['Id'] as num?)?.toInt(),
      tenantId: json['TenantId'] as String?,
      userId: (json['UserId'] as num?)?.toInt(),
      description: json['Description'] as String?,
      qty: (json['Qty'] as num?)?.toInt(),
      costPerUnit: (json['CostPerUnit'] as num?)?.toDouble(),
      sellPerUnit: (json['SellPerUnit'] as num?)?.toDouble(),
      discountAmount: (json['DiscountAmount'] as num?)?.toDouble(),
      vatRate: (json['VatRate'] as num?)?.toDouble(),
      total: (json['Total'] as num?)?.toDouble(),
      invoiceId: json['InvoiceId'] as String?,
      deleted: json['Deleted'] as bool?,
      taxCodeId: json['TaxCodeId'] as String?,
      taxCodeDescription: json['TaxCodeDescription'] as String?,
      nominalCodeId: json['NominalCodeId'] as String?,
      nominalCode: json['NominalCode'] as String?,
      nominalCodeDescription: json['NominalCodeDescription'] as String?,
    );

Map<String, dynamic> _$InvoiceLineResponseToJson(
        InvoiceLineResponse instance) =>
    <String, dynamic>{
      'InvoiceLineId': instance.invoiceLineId,
      'Id': instance.id,
      'TenantId': instance.tenantId,
      'UserId': instance.userId,
      'Description': instance.description,
      'Qty': instance.qty,
      'CostPerUnit': instance.costPerUnit,
      'SellPerUnit': instance.sellPerUnit,
      'DiscountAmount': instance.discountAmount,
      'VatRate': instance.vatRate,
      'Total': instance.total,
      'InvoiceId': instance.invoiceId,
      'Deleted': instance.deleted,
      'TaxCodeId': instance.taxCodeId,
      'TaxCodeDescription': instance.taxCodeDescription,
      'NominalCodeId': instance.nominalCodeId,
      'NominalCode': instance.nominalCode,
      'NominalCodeDescription': instance.nominalCodeDescription,
    };
