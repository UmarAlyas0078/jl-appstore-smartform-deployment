// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_customer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCustomerResponse _$CreateCustomerResponseFromJson(
        Map<String, dynamic> json) =>
    CreateCustomerResponse(
      customerId: (json['CustomerId'] as num?)?.toInt(),
      customerUniqueId: json['CustomerUniqueId'] as String?,
      customerStringId: json['CustomerStringId'] as String?,
      customerName: json['CustomerName'] as String?,
      customerAddress1: json['CustomerAddress1'] as String?,
      customerAddress2: json['CustomerAddress2'] as String?,
      customerAddress3: json['CustomerAddress3'] as String?,
      customerAddress4: json['CustomerAddress4'] as String?,
      customerPostcode: json['CustomerPostcode'] as String?,
      customerTelephone: json['CustomerTelephone'] as String?,
      customerContactTelephone: json['CustomerContactTelephone'] as String?,
      customerContactName: json['CustomerContactName'] as String?,
      customerEmailAddress: json['CustomerEmailAddress'] as String?,
      accountManagerId: (json['AccountManagerId'] as num?)?.toInt(),
      siteId: (json['SiteId'] as num?)?.toInt(),
      siteName: json['SiteName'] as String?,
      siteAddress1: json['SiteAddress1'] as String?,
      siteAddress2: json['SiteAddress2'] as String?,
      siteAddress3: json['SiteAddress3'] as String?,
      siteAddress4: json['SiteAddress4'] as String?,
      sitePostcode: json['SitePostcode'] as String?,
      siteContactName: json['SiteContactName'] as String?,
      siteTelephone: json['SiteTelephone'] as String?,
      siteEmailAddress: json['SiteEmailAddress'] as String?,
    );

Map<String, dynamic> _$CreateCustomerResponseToJson(
        CreateCustomerResponse instance) =>
    <String, dynamic>{
      'CustomerId': instance.customerId,
      'CustomerUniqueId': instance.customerUniqueId,
      'CustomerStringId': instance.customerStringId,
      'CustomerName': instance.customerName,
      'CustomerAddress1': instance.customerAddress1,
      'CustomerAddress2': instance.customerAddress2,
      'CustomerAddress3': instance.customerAddress3,
      'CustomerAddress4': instance.customerAddress4,
      'CustomerPostcode': instance.customerPostcode,
      'CustomerTelephone': instance.customerTelephone,
      'CustomerContactTelephone': instance.customerContactTelephone,
      'CustomerContactName': instance.customerContactName,
      'CustomerEmailAddress': instance.customerEmailAddress,
      'AccountManagerId': instance.accountManagerId,
      'SiteId': instance.siteId,
      'SiteName': instance.siteName,
      'SiteAddress1': instance.siteAddress1,
      'SiteAddress2': instance.siteAddress2,
      'SiteAddress3': instance.siteAddress3,
      'SiteAddress4': instance.siteAddress4,
      'SitePostcode': instance.sitePostcode,
      'SiteContactName': instance.siteContactName,
      'SiteTelephone': instance.siteTelephone,
      'SiteEmailAddress': instance.siteEmailAddress,
    };
