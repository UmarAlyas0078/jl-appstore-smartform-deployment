// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nominal_code_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NominalCodeResponse _$NominalCodeResponseFromJson(Map<String, dynamic> json) =>
    NominalCodeResponse(
      id: json['Id'] as String,
      code: json['Code'] as String,
      description: json['Description'] as String?,
      nominalCodeType: json['NominalCodeType'] as String?,
      isDefault: json['IsDefault'] as bool?,
    );

Map<String, dynamic> _$NominalCodeResponseToJson(
        NominalCodeResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Code': instance.code,
      'Description': instance.description,
      'NominalCodeType': instance.nominalCodeType,
      'IsDefault': instance.isDefault,
    };
