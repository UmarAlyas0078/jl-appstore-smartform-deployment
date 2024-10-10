// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_lines.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InvoiceLines _$InvoiceLinesFromJson(Map<String, dynamic> json) => InvoiceLines(
      invoiceLineId: json['InvoiceLineId'] as String?,
      id: (json['Id'] as num?)?.toInt(),
      tenantId: json['TenantId'] as String?,
      userId: (json['UserId'] as num?)?.toInt(),
      description: json['Description'] as String?,
      qty: (json['Qty'] as num?)?.toInt(),
      costPerUnit: (json['CostPerUnit'] as num?)?.toInt(),
      sellPerUnit: (json['SellPerUnit'] as num?)?.toInt(),
      discountAmount: (json['DiscountAmount'] as num?)?.toInt(),
      vatRate: (json['VatRate'] as num?)?.toInt(),
      total: (json['Total'] as num?)?.toInt(),
      invoiceId: json['InvoiceId'] as String?,
      deleted: json['Deleted'] as bool?,
      taxCodeId: json['TaxCodeId'] as String?,
      taxCodeDescription: json['TaxCodeDescription'] as String?,
      nominalCodeId: json['NominalCodeId'] as String?,
      nominalCode: json['NominalCode'] as String?,
      nominalCodeDescription: json['NominalCodeDescription'] as String?,
    );

Map<String, dynamic> _$InvoiceLinesToJson(InvoiceLines instance) =>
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
