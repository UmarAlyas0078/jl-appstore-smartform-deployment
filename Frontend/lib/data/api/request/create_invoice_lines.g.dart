// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_invoice_lines.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateInvoiceLines _$CreateInvoiceLinesFromJson(Map<String, dynamic> json) =>
    CreateInvoiceLines(
      description: json['description'] as String? ?? '',
      qty: (json['qty'] as num?)?.toDouble() ?? 0.0,
      costPerUnit: (json['costPerUnit'] as num?)?.toDouble() ?? 0.0,
      sellPerUnit: (json['sellPerUnit'] as num?)?.toDouble() ?? 0.0,
      discountAmount: (json['discountAmount'] as num?)?.toDouble() ?? 0.0,
      vatRate: (json['vatRate'] as num?)?.toDouble() ?? 0.0,
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
      taxCodeId: json['taxCodeId'] as String?,
      taxCodeDescription: json['taxCodeDescription'] as String? ?? '',
      nominalCodeId: json['nominalCodeId'] as String? ?? '',
      nominalCode: json['nominalCode'] as String? ?? '',
      nominalCodeDescription: json['nominalCodeDescription'] as String?,
    );

Map<String, dynamic> _$CreateInvoiceLinesToJson(CreateInvoiceLines instance) =>
    <String, dynamic>{
      'description': instance.description,
      'qty': instance.qty,
      'costPerUnit': instance.costPerUnit,
      'sellPerUnit': instance.sellPerUnit,
      'discountAmount': instance.discountAmount,
      'vatRate': instance.vatRate,
      'total': instance.total,
      'taxCodeId': instance.taxCodeId,
      'taxCodeDescription': instance.taxCodeDescription,
      'nominalCodeId': instance.nominalCodeId,
      'nominalCode': instance.nominalCode,
      'nominalCodeDescription': instance.nominalCodeDescription,
    };
