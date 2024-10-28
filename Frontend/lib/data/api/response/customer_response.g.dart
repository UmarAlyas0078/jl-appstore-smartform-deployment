// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerResponse _$CustomerResponseFromJson(Map<String, dynamic> json) =>
    CustomerResponse(
      id: (json['Id'] as num).toInt(),
      name: json['Name'] as String,
      uniqueId: json['UniqueId'] as String,
    );

Map<String, dynamic> _$CustomerResponseToJson(CustomerResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
    };
