// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_tax_rate_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchTaxRateResponse _$SearchTaxRateResponseFromJson(
        Map<String, dynamic> json) =>
    SearchTaxRateResponse(
      id: json['Id'] as String,
      code: json['Code'] as String,
      value: (json['Value'] as num?)?.toDouble(),
      description: json['Description'] as String,
      isDefault: json['IsDefault'] as bool,
    );

Map<String, dynamic> _$SearchTaxRateResponseToJson(
        SearchTaxRateResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Code': instance.code,
      'Value': instance.value,
      'Description': instance.description,
      'IsDefault': instance.isDefault,
    };
