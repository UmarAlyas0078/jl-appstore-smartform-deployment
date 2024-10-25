// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_customer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchCustomerResponse _$SearchCustomerResponseFromJson(
        Map<String, dynamic> json) =>
    SearchCustomerResponse(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
    );

Map<String, dynamic> _$SearchCustomerResponseToJson(
        SearchCustomerResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
    };
