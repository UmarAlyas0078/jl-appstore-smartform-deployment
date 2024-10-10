// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_update_version_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InvoiceUpdateVersionResponse _$InvoiceUpdateVersionResponseFromJson(
        Map<String, dynamic> json) =>
    InvoiceUpdateVersionResponse(
      type: json['type'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$InvoiceUpdateVersionResponseToJson(
        InvoiceUpdateVersionResponse instance) =>
    <String, dynamic>{
      'type': instance.type,
      'data': instance.data,
    };
