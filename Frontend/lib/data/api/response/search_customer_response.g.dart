// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_customer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchCustomerResponse _$SearchCustomerResponseFromJson(
        Map<String, dynamic> json) =>
    SearchCustomerResponse(
      id: (json['Id'] as num?)?.toInt(),
      stringId: json['StringId'] as String?,
      name: json['Name'] as String?,
      address1: json['Address1'] as String?,
      address2: json['Address2'] as String?,
      address3: json['Address3'] as String?,
      address4: json['Address4'] as String?,
      postCode: json['PostCode'] as String?,
      contact: json['Contact'] as String?,
      emailAddress: json['EmailAddress'] as String?,
      telephone: json['Telephone'] as String?,
      accountManagerId: (json['AccountManagerId'] as num?)?.toInt(),
      accountManagerName: json['AccountManagerName'] as String?,
      isOrderNumberMandatory: json['IsOrderNumberMandatory'] as bool?,
      fcLibraryId: (json['FCLibraryId'] as num?)?.toInt(),
      impactJobPriority: json['ImpactJobPriority'] as bool?,
    );

Map<String, dynamic> _$SearchCustomerResponseToJson(
        SearchCustomerResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'StringId': instance.stringId,
      'Name': instance.name,
      'Address1': instance.address1,
      'Address2': instance.address2,
      'Address3': instance.address3,
      'Address4': instance.address4,
      'PostCode': instance.postCode,
      'Contact': instance.contact,
      'EmailAddress': instance.emailAddress,
      'Telephone': instance.telephone,
      'AccountManagerId': instance.accountManagerId,
      'AccountManagerName': instance.accountManagerName,
      'IsOrderNumberMandatory': instance.isOrderNumberMandatory,
      'FCLibraryId': instance.fcLibraryId,
      'ImpactJobPriority': instance.impactJobPriority,
    };
