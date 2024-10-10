// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_site_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSiteResponse _$CreateSiteResponseFromJson(Map<String, dynamic> json) =>
    CreateSiteResponse(
      id: (json['Id'] as num?)?.toInt(),
      name: json['Name'] as String?,
      uniqueId: json['UniqueId'] as String?,
      address1: json['Address1'] as String?,
      address2: json['Address2'] as String?,
      address3: json['Address3'] as String?,
      address4: json['Address4'] as String?,
      postcode: json['Postcode'] as String?,
      telephone: json['Telephone'] as String?,
      contactName: json['ContactName'] as String?,
      contactTelephone: json['ContactTelephone'] as String?,
      contactEmailAddress: json['ContactEmailAddress'] as String?,
      customerId: (json['CustomerId'] as num?)?.toInt(),
      customerName: json['CustomerName'] as String?,
      customerAddress1: json['CustomerAddress1'] as String?,
      customerAddress2: json['CustomerAddress2'] as String?,
      customerAddress3: json['CustomerAddress3'] as String?,
      customerAddress4: json['CustomerAddress4'] as String?,
      customerPostcode: json['CustomerPostcode'] as String?,
      accountManagerId: (json['AccountManagerId'] as num?)?.toInt(),
      accountManager: json['AccountManager'] as String?,
      isOrderNumberMandatory: json['IsOrderNumberMandatory'] as bool?,
    );

Map<String, dynamic> _$CreateSiteResponseToJson(CreateSiteResponse instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'UniqueId': instance.uniqueId,
      'Address1': instance.address1,
      'Address2': instance.address2,
      'Address3': instance.address3,
      'Address4': instance.address4,
      'Postcode': instance.postcode,
      'Telephone': instance.telephone,
      'ContactName': instance.contactName,
      'ContactTelephone': instance.contactTelephone,
      'ContactEmailAddress': instance.contactEmailAddress,
      'CustomerId': instance.customerId,
      'CustomerName': instance.customerName,
      'CustomerAddress1': instance.customerAddress1,
      'CustomerAddress2': instance.customerAddress2,
      'CustomerAddress3': instance.customerAddress3,
      'CustomerAddress4': instance.customerAddress4,
      'CustomerPostcode': instance.customerPostcode,
      'AccountManagerId': instance.accountManagerId,
      'AccountManager': instance.accountManager,
      'IsOrderNumberMandatory': instance.isOrderNumberMandatory,
    };
