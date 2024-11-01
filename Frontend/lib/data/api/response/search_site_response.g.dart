// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_site_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchSiteResponse _$SearchSiteResponseFromJson(Map<String, dynamic> json) =>
    SearchSiteResponse(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
      customerId: (json['CustomerId'] as num?)?.toInt(),
      customerStringId: json['CustomerStringId'] as String?,
      customerName: json['CustomerName'] as String?,
      jobTypeIds: json['JobTypeIds'] as String?,
      jobCategoryIds: json['JobCategoryIds'] as String?,
      contact: json['Contact'] as String?,
      postCode: json['Postcode'] as String?,
      telephone: json['Telephone'] as String?,
    );

Map<String, dynamic> _$SearchSiteResponseToJson(SearchSiteResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
      'CustomerId': instance.customerId,
      'CustomerStringId': instance.customerStringId,
      'CustomerName': instance.customerName,
      'JobTypeIds': instance.jobTypeIds,
      'JobCategoryIds': instance.jobCategoryIds,
      'Contact': instance.contact,
      'Postcode': instance.postCode,
      'Telephone': instance.telephone,
    };
